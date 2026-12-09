"""Import only the four pinned CPU models from an explicitly supplied donor APK."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import tempfile
import zipfile


ROOT = Path(__file__).resolve().parent.parent
DONOR_SHA256 = 'c5de608db2b1f169ae422bb6364343f16ebd1bf313f35979a78ddc5b591804c4'
MODEL_NAMES = {
    'assets/ort_m9/styletrans_low_864x1120.onnx',
    'assets/ort_m9/styletrans_high_864x1120.onnx',
    'assets/ort_m9/colorfix_544x544.onnx',
    'assets/ort_m9/selfie_seg.onnx',
}


def digest(stream):
    value = hashlib.sha256()
    for chunk in iter(lambda: stream.read(1024 * 1024), b''):
        value.update(chunk)
    return value.hexdigest()


def import_models(donor_apk, output_dir):
    manifest = json.loads((ROOT / 'cas-cpu/ort_manifest.json').read_text(encoding='utf-8-sig'))
    if (manifest['source_apk_sha256'] != DONOR_SHA256 or
            set(manifest['assets']) != MODEL_NAMES):
        raise ValueError('CPU model manifest does not match the reviewed donor and four-model inventory')
    with donor_apk.open('rb') as donor:
        if digest(donor) != DONOR_SHA256:
            raise ValueError('Donor APK SHA-256 mismatch; expected ' + DONOR_SHA256)
    # Validate every model before creating or changing the destination files.
    with tempfile.TemporaryDirectory(prefix='leica-cpu-models-') as temporary:
        staging = Path(temporary)
        with zipfile.ZipFile(donor_apk) as archive:
            names = archive.namelist()
            for name, spec in sorted(manifest['assets'].items()):
                if names.count(name) != 1:
                    raise ValueError('Missing or duplicate donor model: ' + name)
                entry = archive.getinfo(name)
                if entry.file_size != spec['size']:
                    raise ValueError('Donor model size mismatch: ' + name)
                target = staging / Path(name).relative_to('assets')
                target.parent.mkdir(parents=True, exist_ok=True)
                with archive.open(entry) as source, target.open('wb') as destination:
                    shutil.copyfileobj(source, destination, 1024 * 1024)
                with target.open('rb') as model:
                    actual = digest(model)
                if target.stat().st_size != spec['size'] or actual != spec['sha256']:
                    raise ValueError('Donor model SHA-256/size mismatch: ' + name)
        for name in sorted(MODEL_NAMES):
            relative = Path(name).relative_to('assets')
            destination = output_dir / relative
            destination.parent.mkdir(parents=True, exist_ok=True)
            # Publish each validated file atomically on the destination filesystem.
            descriptor, pending = tempfile.mkstemp(prefix=destination.name + '.', dir=str(destination.parent))
            os.close(descriptor)
            try:
                shutil.copyfile(str(staging / relative), pending)
                os.replace(pending, str(destination))
            finally:
                if os.path.exists(pending):
                    os.unlink(pending)
    return manifest['assets']


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('donor_apk', type=Path, help='Local copy of the pinned 3.1.0 donor APK')
    parser.add_argument('--output-dir', type=Path, default=ROOT / 'cas-cpu/assets',
                        help='Assets directory; defaults to this checkout\'s cas-cpu/assets')
    args = parser.parse_args()
    try:
        models = import_models(args.donor_apk, args.output_dir)
    except (OSError, ValueError, KeyError, zipfile.BadZipFile, RuntimeError) as error:
        parser.exit(1, str(error) + '\n')
    print(json.dumps({'imported': models}, indent=2))


if __name__ == '__main__':
    main()
