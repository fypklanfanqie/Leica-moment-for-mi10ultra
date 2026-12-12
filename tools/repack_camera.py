"""Replace reviewed DEX/native files; verify every uncompressed APK entry."""
import argparse
import copy
import hashlib
import json
from pathlib import Path
import shutil
import struct
import zipfile

BASE_SHA256 = "2cb062b7021b42e5ad284026d5f220d73057c38a2cbfe859f59783f48192b7bb"
CPU_CLASSES = {
    b"Lorg/haotian/leicaport/CasOrtSupport;",
    b"Lorg/haotian/leicaport/CasProgressNotification;",
    b"Lorg/haotian/leicaport/CasHaptics;",
    b"Lorg/haotian/leicaport/cpu/StyleOrtExecutor;",
    b"Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;",
    b"Lorg/haotian/leicaport/cpu/OrtModelAssets;",
}


def dex_classes(data):
    if not data.startswith(b"dex\n") or len(data) < 112:
        raise ValueError("Invalid DEX header")
    string_count, string_off, type_count, type_off = struct.unpack_from("<4I", data, 56)
    class_count, class_off = struct.unpack_from("<2I", data, 96)
    classes = set()
    for index in range(class_count):
        type_index = struct.unpack_from("<I", data, class_off + index * 32)[0]
        if type_index >= type_count:
            raise ValueError("Invalid DEX class type index")
        string_index = struct.unpack_from("<I", data, type_off + type_index * 4)[0]
        if string_index >= string_count:
            raise ValueError("Invalid DEX descriptor index")
        offset = struct.unpack_from("<I", data, string_off + string_index * 4)[0]
        for _ in range(5):
            size_byte = data[offset]
            offset += 1
            if not size_byte & 128:
                break
        else:
            raise ValueError("Invalid DEX string length")
        descriptor = data[offset:data.index(0, offset)]
        if descriptor in classes:
            raise ValueError("Duplicate class definition within DEX")
        classes.add(descriptor)
    return classes


def validate_dex_inventory(source, changes, additions):
    moved_path = changes["classes.dex"].with_name("classes.dex.moved-classes.txt")
    moved = {line.encode("ascii") for line in moved_path.read_text(encoding="utf-8").splitlines() if line}
    if not moved:
        raise ValueError("Missing relocated class manifest")
    original, result = {}, {}
    for name in source.namelist():
        if name.startswith("classes") and name.endswith(".dex"):
            original[name] = dex_classes(source.read(name))
            result[name] = dex_classes(changes[name].read_bytes()) if name in changes else original[name]
    for name, path in additions.items():
        if name.endswith(".dex"):
            result[name] = dex_classes(path.read_bytes())
    if result["classes17.dex"] != moved:
        raise ValueError("Unexpected relocated class inventory")
    if not moved.issubset(original["classes.dex"]):
        raise ValueError("Relocated classes were not in original classes.dex")
    if additions.get("classes16.dex") and result["classes16.dex"] != CPU_CLASSES:
        raise ValueError("Unexpected CPU class inventory")
    owners = {}
    for name, classes in result.items():
        for descriptor in classes:
            if descriptor in owners:
                raise ValueError("Duplicate class across DEX files: " + repr(descriptor))
            owners[descriptor] = name
    before = set().union(*original.values())
    added = {b"Lorg/haotian/leicaport/CasCompat;"}
    if "classes16.dex" in additions:
        added |= CPU_CLASSES
    if set(owners) != before | added:
        raise ValueError("Combined APK class inventory differs from approved additions")
    return {"original_classes": len(before), "output_classes": len(owners),
            "dex_count": len(result), "relocated_classes": sorted(x.decode() for x in moved),
            "duplicate_definitions": 0}


def digest(stream):
    result = hashlib.sha256()
    for chunk in iter(lambda: stream.read(1024 * 1024), b""):
        result.update(chunk)
    return result.hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("base", type=Path)
    parser.add_argument("patches", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--report", type=Path, required=True)
    parser.add_argument("--cpu-dir", type=Path)
    args = parser.parse_args()
    with args.base.open("rb") as stream:
        actual = digest(stream)
    if actual != BASE_SHA256:
        raise SystemExit("Base APK SHA-256 mismatch; refusing to patch another version")
    changes = {str(path.relative_to(args.patches)).replace("\\", "/"): path
               for path in args.patches.rglob("*") if path.is_file()
               and (path.name.endswith(".dex") or path.name.endswith(".so"))}
    expected_changes = {"classes.dex", "classes10.dex", "classes11.dex", "classes12.dex", "classes14.dex", "classes17.dex",
                        "lib/arm64-v8a/libm9base.so", "lib/arm64-v8a/libleica_fast.so",
                        "lib/arm64-v8a/libmonopan_runner.so"}
    if set(changes) != expected_changes:
        raise SystemExit("Replacement inventory does not match reviewed DEX/native patch set: " + repr(sorted(changes)))
    # This DEX holds relocated original host classes; the patcher verifies the
    # union against the base and forbids duplicate definitions before repacking.
    additions = {"classes17.dex": changes.pop("classes17.dex")}
    if args.cpu_dir:
        manifest = json.loads((args.cpu_dir / "ort_manifest.json").read_text(encoding="utf-8-sig"))
        expected_assets = {
            "assets/ort_m9/styletrans_low_864x1120.onnx",
            "assets/ort_m9/styletrans_high_864x1120.onnx",
            "assets/ort_m9/colorfix_544x544.onnx",
            "assets/ort_m9/selfie_seg.onnx",
        }
        if set(manifest["assets"]) != expected_assets:
            raise SystemExit("Unexpected CPU model inventory")
        for name, spec in manifest["assets"].items():
            path = args.cpu_dir / name
            with path.open("rb") as stream:
                actual_hash = digest(stream)
            if actual_hash != spec["sha256"] or path.stat().st_size != spec["size"]:
                raise SystemExit("CPU model hash/size mismatch: " + name)
            additions[name] = path
        additions["classes16.dex"] = args.cpu_dir / "build/classes.dex"
        with zipfile.ZipFile(args.base) as source:
            for name, expected_hash in manifest["unchanged_r1e_runtime"].items():
                with source.open(name) as stream:
                    if digest(stream) != expected_hash:
                        raise SystemExit("CPU runtime ABI baseline mismatch: " + name)
    with zipfile.ZipFile(args.base) as source:
        if set(additions).intersection(source.namelist()):
            raise SystemExit("Added entries collide with original APK entries")
        class_report = validate_dex_inventory(source, changes, additions)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    report = {"base_sha256": actual, "changed_entries": sorted(changes),
              "added_entries": sorted(additions), "added_entries_sha256": {},
              "removed_entries": [], "replacement_entries_sha256": {},
              "unchanged_entries_verified": 0,
              "native_libraries_verified": 0, "assets_verified": 0,
              "phone_test_performed": False, "dex_inventory": class_report}
    with zipfile.ZipFile(args.base) as source, zipfile.ZipFile(args.output, "w", allowZip64=True) as target:
        source_names = source.namelist()
        if len(set(source_names)) != len(source_names):
            raise SystemExit("Duplicate base APK entries")
        if not set(changes).issubset(source_names):
            raise SystemExit("Replacement entry missing from base APK")
        for entry in source.infolist():
            if entry.filename.startswith("META-INF/"):
                report["removed_entries"].append(entry.filename)
                continue
            # ZipFile.open(..., 'w') rewrites header offsets on its ZipInfo.
            # Never pass the source archive's shared ZipInfo instance to it.
            entry = copy.copy(entry)
            # APK zipalign padding is regenerated by zipalign after repacking.
            entry.extra = b""
            entry.flag_bits &= ~8
            with target.open(entry, "w") as destination:
                if entry.filename in changes:
                    with changes[entry.filename].open("rb") as replacement:
                        shutil.copyfileobj(replacement, destination, 1024 * 1024)
                else:
                    with source.open(entry.filename) as original:
                        shutil.copyfileobj(original, destination, 1024 * 1024)
        for name, path in sorted(additions.items()):
            target.write(path, name, compress_type=zipfile.ZIP_DEFLATED)
    with zipfile.ZipFile(args.base) as source, zipfile.ZipFile(args.output) as target:
        target_names = set(target.namelist())
        expected = (set(source.namelist()) - set(report["removed_entries"])) | set(additions)
        if target_names != expected:
            raise AssertionError("APK entry inventory changed unexpectedly")
        for name in sorted(target_names):
            if name in additions:
                with additions[name].open("rb") as original, target.open(name) as added:
                    expected_hash = digest(original)
                    actual_hash = digest(added)
                if expected_hash != actual_hash:
                    raise AssertionError("Added entry SHA-256 mismatch: " + name)
                report["added_entries_sha256"][name] = actual_hash
                continue
            if name in changes:
                with changes[name].open("rb") as replacement, target.open(name) as after:
                    expected_sha256 = digest(replacement)
                    actual_sha256 = digest(after)
                if actual_sha256 != expected_sha256:
                    raise AssertionError("Replacement entry SHA-256 mismatch: " + name)
                report["replacement_entries_sha256"][name] = actual_sha256
                continue
            with source.open(name) as before, target.open(name) as after:
                if digest(before) != digest(after):
                    raise AssertionError("Unexpected change: " + name)
            report["unchanged_entries_verified"] += 1
            report["native_libraries_verified"] += int(name.startswith("lib/") and name.endswith(".so"))
            report["assets_verified"] += int(name.startswith("assets/"))
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
