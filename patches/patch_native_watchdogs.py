"""Build reviewed cas watchdog and Monopan-loader ELF copies from R1-e.

Never modifies the source APK or analysis/native originals. Model compatibility
and picture quality still require real-device validation. Intended only for the
cas experimental APK, not a generic multi-device release.
"""
import argparse
import hashlib
import json
import os
import shutil
import struct
import subprocess
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SOURCE = ROOT.parent / 'native'
OUTPUT = ROOT / 'lib/arm64-v8a'
TOOL_SUFFIX = '.exe' if os.name == 'nt' else ''
READELF = Path('llvm-readelf' + TOOL_SUFFIX)
OBJDUMP = Path('llvm-objdump' + TOOL_SUFFIX)


def default_ndk_bin():
    """Find the reviewed NDK without depending on a developer's user directory."""
    host = ('windows-x86_64' if os.name == 'nt' else
            'darwin-x86_64' if sys.platform == 'darwin' else 'linux-x86_64')
    ndk_roots = [Path(os.environ[name]) for name in
                 ('ANDROID_NDK_HOME', 'ANDROID_NDK_ROOT') if os.environ.get(name)]
    sdk_roots = [Path(os.environ[name]) for name in
                 ('ANDROID_SDK_ROOT', 'ANDROID_HOME') if os.environ.get(name)]
    if os.environ.get('LOCALAPPDATA'):
        sdk_roots.append(Path(os.environ['LOCALAPPDATA']) / 'Android/Sdk')
    if os.name != 'nt':
        sdk_roots.extend([Path.home() / 'Android/Sdk', Path.home() / 'Library/Android/sdk'])
    ndk_roots.extend(root / 'ndk/26.1.10909125' for root in sdk_roots)
    candidates = [root / 'toolchains/llvm/prebuilt' / host / 'bin' for root in ndk_roots]
    executable = shutil.which('llvm-readelf' + TOOL_SUFFIX)
    if executable:
        candidates.append(Path(executable).parent)
    for candidate in candidates:
        if all((candidate / (name + TOOL_SUFFIX)).is_file()
               for name in ('llvm-readelf', 'llvm-objdump')):
            return candidate
    return None

BASELINES = {
    'libm9base.so': {
        'sha256': 'd8d190ae3529e4c80a8035bfd157e9fa3f9a8dcb69be3efcc32748b92cd7b55e',
        'patches': [
            (0x7b18, 0xbb18, 0x52986a00, 0x52a00040,
             'usleep interval: 50,000 us -> 131,072 us'),
            (0x7b20, 0xbb20, 0x71095e9f, 0x7123c29f,
             'iteration comparison: 599 -> 2288; 2289 sleeps ~= 300.024 s'),
        ],
    },
    'libleica_fast.so': {
        'sha256': '3be1f8a9ad805796cf9e3c19c34ea418435a8d70722517bcebe77e9e2cf2ea08',
        'patches': [
            (0x24034, 0x28034, 0x528ea602, 0x52a000a2,
             'capture worker reply timeout: 30,000 ms -> 327,680 ms'),
            (0x24288, 0x28288, 0x528ea602, 0x52a000a2,
             'prewarm worker reply timeout: 30,000 ms -> 327,680 ms'),
            (0x24b0c, 0x28b0c, 0x52875302, 0x52a000a2,
             'worker startup handshake timeout: 15,000 ms -> 327,680 ms'),
        ],
    },
    'libmonopan_runner.so': {
        'sha256': '83c9d6e2a84f322e7b927d6267cc7df82ed6abb2f947766890ce679e285be3d0',
        'length': 9352,
        'output_sha256': '46fdb4a8bda559b0d6b2be3e2f9187175151c5c9e211170f1e4508b4e89e9299',
        'patches': [
            # load_vendor() already passes absolute APK library paths. Its
            # android_dlextinfo was zeroed before this assignment. Clearing
            # USE_NAMESPACE leaves those paths and RTLD_NOW unchanged and
            # lets the runner's existing LD_LIBRARY_PATH resolve libc++.
            (0x106c, 0x506c, 0x52804008, 0x52800008,
             'Monopan APK libraries: default namespace instead of sphal'),
        ],
    },
}

# The loader experiment must retain the exact algorithm and its M3 parameters.
# These entries are read/verified for the audit and are never replacement files.
PRESERVED_MONOPAN = {
    'lib/arm64-v8a/libmialgo_monopan.so':
        'bc3fc1dc6797f1bef73fc4686ed11004f5a05d26dc04690b5c4fd91fcf38ce45',
    'lib/arm64-v8a/libc++_shared.so':
        '92ee8da641b969254cc8723f64aa115d36c8ffa87115e38bc9cb89e3eefee839',
    'assets/leica_filter_param_m3.bin':
        '6e9217ee8c59872a3d700614681c30742df01d9bc9b44b7f2a170eeaab68052b',
    'assets/legend18/leica_filter_param_m3.bin':
        '6e9217ee8c59872a3d700614681c30742df01d9bc9b44b7f2a170eeaab68052b',
}

MONOPAN_BRIDGE_SHA256 = '917e9aa5d309b52e50770139cfad732e63cdb706c460df9d4048ff11092e67c3'
MONOPAN_INIT_SHA256 = '7ecf844e85358c1fc05927fde8a76258c339066dab2951b524cf4a25de1a2d6f'


def verify_monopan_bridge(data, original):
    if sha256(data) != MONOPAN_BRIDGE_SHA256:
        raise ValueError('Monopan bridge: unreviewed compiled SHA-256')
    executable_load_ranges(data)  # Verifies ELF64, little endian and AArch64.
    if struct.unpack_from('<H', data, 16)[0] != 3:
        raise ValueError('Monopan bridge: expected ELF PIE')
    parameters = original[0x9c8:0xa70]
    if sha256(parameters) != MONOPAN_INIT_SHA256 or parameters not in data:
        raise ValueError('Monopan bridge: original init protocol constants mismatch')
    phoff = struct.unpack_from('<Q', data, 32)[0]
    phentsize, phnum = struct.unpack_from('<HH', data, 54)
    interpreter = None
    dynamic = None
    for index in range(phnum):
        kind, flags, off, vma, _, filesz, _, alignment = struct.unpack_from('<IIQQQQQQ', data, phoff + index * phentsize)
        if kind == 1 and (alignment < 16384 or off % alignment != vma % alignment):
            raise ValueError('Monopan bridge: invalid 16 KiB ELF alignment')
        if kind == 3:
            interpreter = data[off:off + filesz].rstrip(b'\0')
        if kind == 2:
            dynamic = (off, filesz)
    if interpreter != b'/system/bin/linker64' or dynamic is None:
        raise ValueError('Monopan bridge: incorrect interpreter or dynamic table')
    return {'compiled_sha256': sha256(data), 'length': len(data),
            'elf_type': 'AArch64 PIE', 'segment_alignment': 16384,
            'init_parameter_sha256': sha256(parameters),
            'init_parameter_bytes': len(parameters),
            'input_protocol': 'NV21, 3*width*height/2 bytes',
            'output_protocol': 'Y plane, width*height bytes',
            'device_test_performed': False}


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def executable_load_ranges(data):
    if data[:5] != b'\x7fELF\x02' or data[5] != 1:
        raise ValueError('Expected little-endian ELF64')
    if struct.unpack_from('<H', data, 18)[0] != 183:
        raise ValueError('Expected AArch64 machine')
    phoff = struct.unpack_from('<Q', data, 32)[0]
    phentsize, phnum = struct.unpack_from('<HH', data, 54)
    result = []
    for index in range(phnum):
        kind, flags, off, vma, _, filesz, _, _ = struct.unpack_from(
            '<IIQQQQQQ', data, phoff + index * phentsize)
        if kind == 1 and flags & 1:
            result.append((off, off + filesz, vma))
    return result


def disassemble(path, start, stop):
    return subprocess.check_output([
        str(OBJDUMP), '-d', '--start-address=' + hex(start),
        '--stop-address=' + hex(stop), str(path)
    ], text=True, encoding='utf-8')


def main():
    global ROOT, SOURCE, OUTPUT, READELF, OBJDUMP
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--base-apk', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--ndk-bin', type=Path,
                        help='NDK LLVM bin directory; defaults to Android environment, SDK, or PATH discovery')
    parser.add_argument('--monopan-bridge', type=Path,
                        help='Optional exact reviewed bridge runner; algorithm/model entries remain unchanged')
    args = parser.parse_args()
    ndk_bin = args.ndk_bin if args.ndk_bin is not None else default_ndk_bin()
    if ndk_bin is None:
        parser.error('NDK LLVM tools not found; set ANDROID_NDK_HOME or pass --ndk-bin')
    for name in ('llvm-readelf', 'llvm-objdump'):
        if not (ndk_bin / (name + TOOL_SUFFIX)).is_file():
            parser.error('Missing NDK tool: ' + str(ndk_bin / (name + TOOL_SUFFIX)))
    OUTPUT = args.output / 'lib/arm64-v8a'
    ROOT = args.output.parent / 'watchdog-audit'
    SOURCE = ROOT / 'originals'
    READELF = ndk_bin / ('llvm-readelf' + TOOL_SUFFIX)
    OBJDUMP = ndk_bin / ('llvm-objdump' + TOOL_SUFFIX)
    SOURCE.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(args.base_apk) as archive:
        preserved = {}
        for entry, expected in PRESERVED_MONOPAN.items():
            actual = sha256(archive.read(entry))
            if actual != expected:
                raise ValueError(f'{entry}: algorithm/dependency baseline mismatch')
            if (args.output / entry).exists():
                raise ValueError(f'{entry}: unexpected algorithm/dependency replacement')
            preserved[entry] = actual
        for name in BASELINES:
            (SOURCE / name).write_bytes(archive.read('lib/arm64-v8a/' + name))
    # Validate every input before creating any output library.
    inputs = {}
    for name, spec in BASELINES.items():
        source = SOURCE / name
        data = source.read_bytes()
        if sha256(data) != spec['sha256']:
            raise ValueError(f'{name}: baseline SHA-256 mismatch; refusing to patch')
        if 'length' in spec and len(data) != spec['length']:
            raise ValueError(f'{name}: baseline file length mismatch')
        executable = executable_load_ranges(data)
        for off, vma, before, after, description in spec['patches']:
            if off % 4 or vma % 4:
                raise ValueError(f'{name}@{off:#x}: unaligned AArch64 instruction')
            if struct.unpack_from('<I', data, off)[0] != before:
                raise ValueError(f'{name}@{off:#x}: original instruction mismatch')
            if not any(a <= off and off + 4 <= b and vma == base + off - a
                       for a, b, base in executable):
                raise ValueError(f'{name}@{off:#x}: executable VMA mapping mismatch')
        inputs[name] = data

    bridge_data = None
    bridge_verification = None
    if args.monopan_bridge is not None:
        bridge_data = args.monopan_bridge.read_bytes()
        bridge_verification = verify_monopan_bridge(bridge_data, inputs['libmonopan_runner.so'])

    OUTPUT.mkdir(parents=True, exist_ok=True)
    report = {
        'purpose': 'cas-only experimental APK; watchdog limits and Monopan loader namespace',
        'does_not_establish': 'successful Monopan execution, CPU model compatibility or original-model image quality',
        'changed_apk_entries': ['lib/arm64-v8a/' + name for name in BASELINES],
        'preserved_monopan_entries_sha256': preserved,
        'libraries': {},
    }
    for name, spec in BASELINES.items():
        data = inputs[name]
        if name == 'libmonopan_runner.so' and bridge_data is not None:
            path = OUTPUT / name
            path.write_bytes(bridge_data)
            if sha256(path.read_bytes()) != MONOPAN_BRIDGE_SHA256:
                raise AssertionError('Monopan bridge output hash mismatch')
            if (SOURCE / name).read_bytes() != data:
                raise AssertionError('Original Monopan runner changed during bridge replacement')
            (ROOT / (name + '.new-elf.txt')).write_text(
                subprocess.check_output([str(READELF), '-h', '-l', '-d', str(path)], text=True, encoding='utf-8'), encoding='utf-8')
            report['libraries'][name] = {
                'input_sha256': sha256(data), 'output_sha256': sha256(bridge_data),
                'original_length': len(data), 'length': len(bridge_data),
                'replacement_kind': 'whole runner replacement; new executable ELF',
                'source_path': str(args.monopan_bridge.resolve()),
                'compiled_sha256': MONOPAN_BRIDGE_SHA256,
                'source_files': ['patches/native/monopan_bridge.c', 'patches/native/monopan_protocol.h'],
                'verification': bridge_verification,
                'algorithm_or_parameters_modified': False,
                'original_elf_headers_expected_equal': False,
            }
            continue
        patched = bytearray(data)
        allowed = set()
        expected_changed = set()
        for off, vma, before, after, description in spec['patches']:
            struct.pack_into('<I', patched, off, after)
            allowed.update(range(off, off + 4))
            before_bytes = struct.pack('<I', before)
            after_bytes = struct.pack('<I', after)
            expected_changed.update(off + i for i in range(4)
                                    if before_bytes[i] != after_bytes[i])
        changed = {i for i, (a, b) in enumerate(zip(data, patched)) if a != b}
        if (len(patched) != len(data) or not changed <= allowed
                or changed != expected_changed):
            raise AssertionError(f'{name}: unexpected changes beyond instruction whitelist')
        if 'output_sha256' in spec and sha256(patched) != spec['output_sha256']:
            raise AssertionError(f'{name}: final SHA-256 mismatch')
        path = OUTPUT / name
        path.write_bytes(patched)
        if (SOURCE / name).read_bytes() != data:
            raise AssertionError(f'{name}: source changed during patching')
        # ELF headers, dynamic table and dependency declarations must be identical.
        for option in ('-h', '-l', '-d'):
            original = subprocess.check_output([str(READELF), option, str(SOURCE / name)], stderr=subprocess.DEVNULL)
            updated = subprocess.check_output([str(READELF), option, str(path)], stderr=subprocess.DEVNULL)
            if original != updated:
                raise AssertionError(f'{name}: ELF {option} changed unexpectedly')
        patches = []
        records = []
        for off, vma, before, after, description in spec['patches']:
            patches.append({'file_offset': hex(off), 'virtual_address': hex(vma),
                            'before_le_bytes': struct.pack('<I', before).hex(),
                            'after_le_bytes': struct.pack('<I', after).hex(),
                            'description': description})
            records.append(description + '\nBEFORE\n' +
                           disassemble(SOURCE / name, vma - 8, vma + 12) +
                           '\nAFTER\n' + disassemble(path, vma - 8, vma + 12))
        (ROOT / (name + '.before-after.txt')).write_text('\n\n'.join(records), encoding='utf-8')
        report['libraries'][name] = {
            'input_sha256': sha256(data), 'output_sha256': sha256(patched),
            'length': len(data), 'actual_changed_byte_count': len(changed),
            'actual_changed_file_offsets': [hex(i) for i in sorted(changed)],
            'patches': patches,
        }
    (ROOT / 'patch-report.json').write_text(json.dumps(report, indent=2), encoding='utf-8')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
