#!/usr/bin/env python3
"""Verify an on-disk motion JPEG, extract its MP4, and decode every media frame.

Requires ffprobe and ffmpeg. A static JPEG, misleading XMP, truncated MP4, missing
video frames, or a decoding error all produce a failed report and nonzero exit.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import math
from pathlib import Path
import shutil
import subprocess
import sys
import xml.etree.ElementTree as ET


XMP_HEADER = b"http://ns.adobe.com/xap/1.0/\x00"
CAMERA_NS = "http://ns.google.com/photos/1.0/camera/"
ITEM_NS = "http://ns.google.com/photos/1.0/container/item/"
CONTAINER_NS = "http://ns.google.com/photos/1.0/container/"


class InvalidPhoto(ValueError):
    """The supplied bytes do not prove that a usable motion photo exists."""


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def jpeg_segments(data: bytes) -> tuple[int, list[dict]]:
    """Parse the primary JPEG, including stuffed scan data, through its EOI.

    APP1 payloads are read by declared segment length; neither XMP text nor an
    arbitrary ftyp sequence elsewhere in the file is treated as a video header.
    """
    if data[:2] != b"\xff\xd8":
        raise InvalidPhoto("Input does not start with JPEG SOI")
    position = 2
    segments = []
    in_scan = False
    saw_scan = False
    while position < len(data):
        if in_scan:
            position = data.find(b"\xff", position)
            if position < 0:
                raise InvalidPhoto("JPEG scan has no end marker")
        marker_start = position
        if data[position] != 0xFF:
            raise InvalidPhoto(f"Expected JPEG marker at offset {position}")
        while position < len(data) and data[position] == 0xFF:
            position += 1
        if position >= len(data):
            raise InvalidPhoto("Truncated JPEG marker")
        marker = data[position]
        position += 1
        if in_scan and (marker == 0 or 0xD0 <= marker <= 0xD7):
            continue
        in_scan = False
        if marker == 0xD9:
            if not saw_scan:
                raise InvalidPhoto("JPEG contains no image scan")
            return position, segments
        if marker in (0, 0xD8) or 0xD0 <= marker <= 0xD7:
            raise InvalidPhoto(f"Unexpected JPEG marker FF{marker:02X}")
        if marker == 0x01:  # TEM has no payload length.
            continue
        if position + 2 > len(data):
            raise InvalidPhoto("Truncated JPEG segment length")
        length = int.from_bytes(data[position:position + 2], "big")
        end = position + length
        if length < 2 or end > len(data):
            raise InvalidPhoto(f"Invalid JPEG segment boundary at {marker_start}")
        if marker == 0xE1:
            segments.append({"offset": marker_start, "payload": data[position + 2:end]})
        position = end
        if marker == 0xDA:
            saw_scan = True
            in_scan = True
    raise InvalidPhoto("Primary JPEG has no EOI")


def property_value(element: ET.Element, namespace: str, name: str) -> str | None:
    key = f"{{{namespace}}}{name}"
    value = element.attrib.get(key)
    if value is not None:
        return value.strip()
    child = element.find(key)
    return child.text.strip() if child is not None and child.text else None


def integer(value: str | None, label: str, minimum: int = 0) -> int:
    try:
        result = int(value) if value is not None else -1
    except (ValueError, TypeError) as exc:
        raise InvalidPhoto(f"Invalid integer for {label}: {value!r}") from exc
    if result < minimum:
        raise InvalidPhoto(f"{label} must be at least {minimum}")
    return result


def motion_metadata(app1: list[dict], file_size: int, jpeg_end: int) -> dict:
    packets = []
    offsets = []
    container_ranges = []
    enabled = False
    for segment in app1:
        payload = segment["payload"]
        if not payload.startswith(XMP_HEADER):
            continue
        xml_bytes = payload[len(XMP_HEADER):].rstrip(b"\x00 \r\n\t")
        if b"<!DOCTYPE" in xml_bytes or b"<!ENTITY" in xml_bytes:
            raise InvalidPhoto("XMP declarations containing DTD/entities are unsupported")
        try:
            root = ET.fromstring(xml_bytes)
        except ET.ParseError as exc:
            raise InvalidPhoto(f"Invalid APP1 XMP XML at {segment['offset']}: {exc}") from exc
        packet = {"app1_offset": segment["offset"], "xml_bytes": len(xml_bytes), "items": []}
        for element in root.iter():
            for name in ("MotionPhoto", "MicroVideo"):
                if property_value(element, CAMERA_NS, name) == "1":
                    enabled = True
            offset = property_value(element, CAMERA_NS, "MicroVideoOffset")
            if offset is not None:
                offsets.append(integer(offset, "MicroVideoOffset", 1))
            if element.tag != f"{{{CONTAINER_NS}}}Item":
                continue
            item = {name: property_value(element, ITEM_NS, name)
                    for name in ("Mime", "Semantic", "Length", "Padding")}
            item["Length"] = integer(item["Length"], "Container Item Length")
            item["Padding"] = integer(item["Padding"] or "0", "Container Item Padding")
            packet["items"].append(item)
        items = packet["items"]
        for index, item in enumerate(items):
            if item["Mime"] != "video/mp4" or item["Semantic"] != "MotionPhoto":
                continue
            length = integer(str(item["Length"]), "MotionPhoto Item Length", 1)
            # Container items are ordered on disk. Length and padding of the
            # final item(s) anchor the desired video range relative to EOF.
            suffix_size = sum(entry["Length"] + entry["Padding"] for entry in items[index:])
            start = file_size - suffix_size
            container_ranges.append((start, start + length))
            enabled = True
        packets.append(packet)
    if not packets:
        raise InvalidPhoto("No standard XMP packet in primary JPEG APP1 segments")
    if not enabled:
        raise InvalidPhoto("APP1 XMP does not identify an enabled motion photo")
    ranges = [(file_size - offset, file_size) for offset in offsets] + container_ranges
    if not ranges:
        raise InvalidPhoto("Motion XMP has no MicroVideoOffset or MotionPhoto Item Length")
    if len(set(ranges)) != 1:
        raise InvalidPhoto(f"XMP video boundaries disagree: {ranges}")
    start, end = ranges[0]
    if start < jpeg_end or end > file_size or start >= end:
        raise InvalidPhoto(f"Video range [{start}, {end}) overlaps JPEG or exceeds file")
    return {"packets": packets, "micro_video_offsets": offsets,
            "container_ranges": container_ranges, "video_start": start,
            "video_end": end, "video_length": end - start}


def mp4_boxes(video: bytes) -> list[dict]:
    boxes = []
    position = 0
    while position < len(video):
        if len(video) - position < 8:
            raise InvalidPhoto(f"Truncated MP4 box header at {position}")
        size = int.from_bytes(video[position:position + 4], "big")
        kind = video[position + 4:position + 8]
        header = 8
        if size == 1:
            if len(video) - position < 16:
                raise InvalidPhoto("Truncated extended MP4 box header")
            size = int.from_bytes(video[position + 8:position + 16], "big")
            header = 16
        elif size == 0:
            size = len(video) - position
        if size < header or position + size > len(video):
            raise InvalidPhoto(f"Invalid MP4 {kind!r} box boundary at {position}")
        if not all(32 <= char <= 126 for char in kind):
            raise InvalidPhoto(f"Invalid MP4 box type at {position}")
        if position == 0 and (kind != b"ftyp" or size < header + 8):
            raise InvalidPhoto("XMP video boundary does not point to a valid MP4 ftyp box")
        boxes.append({"offset": position, "type": kind.decode("ascii"), "size": size})
        position += size
    kinds = {box["type"] for box in boxes}
    if not {"ftyp", "moov", "mdat"} <= kinds:
        raise InvalidPhoto("MP4 lacks ftyp, moov, or mdat")
    return boxes


def executable(value: str) -> str:
    found = shutil.which(value)
    if not found:
        raise InvalidPhoto(f"Required executable not found: {value}")
    return found


def run_tool(command: list[str], timeout: float) -> dict:
    try:
        result = subprocess.run(command, capture_output=True, timeout=timeout,
                                encoding="utf-8", errors="replace", check=False)
    except subprocess.TimeoutExpired as exc:
        raise InvalidPhoto(f"{Path(command[0]).name} exceeded {timeout:g}s timeout") from exc
    return {"command": command, "returncode": result.returncode,
            "stdout": result.stdout, "stderr": result.stderr}


def positive_number(value) -> float | None:
    try:
        number = float(value)
    except (TypeError, ValueError):
        return None
    return number if math.isfinite(number) and number > 0 else None


def inspect_media(mp4_path: Path, args: argparse.Namespace, report: dict) -> None:
    probe = run_tool([executable(args.ffprobe), "-v", "error", "-count_frames",
                      "-show_streams", "-show_format", "-of", "json", str(mp4_path)], args.timeout)
    report["ffprobe"] = probe
    if probe["returncode"]:
        raise InvalidPhoto("ffprobe failed to inspect extracted MP4")
    try:
        media = json.loads(probe["stdout"])
    except json.JSONDecodeError as exc:
        raise InvalidPhoto("ffprobe did not return valid JSON") from exc
    report["media"] = media
    streams = media.get("streams", [])
    summaries = []
    for stream in streams:
        rotation = stream.get("tags", {}).get("rotate")
        for side_data in stream.get("side_data_list", []):
            if "rotation" in side_data:
                rotation = side_data["rotation"]
        summaries.append({key: stream.get(key) for key in (
            "index", "codec_type", "codec_name", "width", "height", "duration",
            "nb_frames", "nb_read_frames", "avg_frame_rate", "sample_rate", "channels")}
                         | {"rotation": rotation})
    report["streams"] = summaries
    videos = [stream for stream in streams if stream.get("codec_type") == "video"
              and not stream.get("disposition", {}).get("attached_pic")]
    if not videos:
        raise InvalidPhoto("Extracted MP4 has no video stream")
    valid_video = False
    for video in videos:
        frames = positive_number(video.get("nb_read_frames"))
        duration = (positive_number(video.get("duration"))
                    or positive_number(media.get("format", {}).get("duration")))
        if frames and duration and video.get("width", 0) > 0 and video.get("height", 0) > 0:
            valid_video = True
    if not valid_video:
        raise InvalidPhoto("No video stream with counted frames, positive duration, and dimensions")
    decode = run_tool([executable(args.ffmpeg), "-nostdin", "-v", "error", "-xerror",
                       "-i", str(mp4_path), "-map", "0:v", "-map", "0:a?",
                       "-f", "null", "-"], args.timeout)
    report["decode"] = decode
    report["decode_success"] = decode["returncode"] == 0 and not decode["stderr"].strip()
    if not report["decode_success"]:
        raise InvalidPhoto("Full ffmpeg decode failed or reported media errors")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("jpeg", type=Path, help="Saved motion JPEG to verify")
    parser.add_argument("--output-dir", type=Path, required=True, help="MP4 and report destination")
    parser.add_argument("--ffprobe", default="ffprobe", help="ffprobe executable, default: PATH")
    parser.add_argument("--ffmpeg", default="ffmpeg", help="ffmpeg executable, default: PATH")
    parser.add_argument("--timeout", type=float, default=120, help="Timeout per media tool in seconds")
    args = parser.parse_args()
    if not math.isfinite(args.timeout) or args.timeout <= 0:
        parser.error("--timeout must be a positive finite number")
    args.output_dir = args.output_dir.resolve()
    args.output_dir.mkdir(parents=True, exist_ok=True)
    input_path = args.jpeg.resolve()
    report = {"schema_version": 1, "input": str(input_path), "success": False,
              "jpeg_sha256": None, "video_sha256": None, "video_exists": False,
              "decode_success": False, "streams": [], "errors": []}
    try:
        data = input_path.read_bytes()
        report["jpeg_sha256"] = sha256(data)
        report["file_size"] = len(data)
        jpeg_end, app1 = jpeg_segments(data)
        report["primary_jpeg_end"] = jpeg_end
        report["trailing_bytes"] = len(data) - jpeg_end
        report["app1_segments"] = len(app1)
        report["standard_xmp_packets"] = sum(
            entry["payload"].startswith(XMP_HEADER) for entry in app1)
        report["xmp"] = motion_metadata(app1, len(data), jpeg_end)
        start, end = report["xmp"]["video_start"], report["xmp"]["video_end"]
        video = data[start:end]
        report["mp4_boxes"] = mp4_boxes(video)
        report["video_exists"] = True
        report["video_sha256"] = sha256(video)
        report["video_size"] = len(video)
        mp4_path = args.output_dir / f"{input_path.stem}.motion.mp4"
        if mp4_path == input_path:
            raise InvalidPhoto("Output MP4 path would overwrite input")
        mp4_path.write_bytes(video)
        report["extracted_mp4"] = str(mp4_path)
        inspect_media(mp4_path, args, report)
        report["success"] = True
    except (InvalidPhoto, OSError) as exc:
        report["errors"].append(str(exc))
    report_path = args.output_dir / "report.json"
    report_path.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(json.dumps({"success": report["success"], "video_exists": report["video_exists"],
                      "decode_success": report["decode_success"], "report": str(report_path),
                      "errors": report["errors"]}, ensure_ascii=False))
    return 0 if report["success"] else 1


if __name__ == "__main__":
    sys.exit(main())
