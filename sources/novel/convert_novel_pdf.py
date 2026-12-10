#!/usr/bin/env python3
"""Extract the source PDF's OCR layer into page-indexed Markdown."""

from __future__ import annotations

import argparse
import hashlib
import json
import platform
from pathlib import Path
import re
import subprocess

import fitz
from PIL import Image, __version__ as pillow_version


EXPECTED_SOURCE_SHA256 = "b90ed91df90a5aac770cdba60d453d9976af3c0a071ad4d684e8c5bb2576ecbe"
IMAGE_PAGES = (1, 2, 3, 4, 5, 6, 7, 82, 136, 193, 194, 243, 244, 281, 282, 301, 307)


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("pdf", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    source = args.pdf.read_bytes()
    if sha256(source) != EXPECTED_SOURCE_SHA256:
        raise SystemExit("The PDF does not match the recorded source SHA-256.")

    result = subprocess.run(
        ["pdftotext", "-layout", "-enc", "UTF-8", str(args.pdf), "-"],
        check=True,
        capture_output=True,
    )
    text = result.stdout.decode("utf-8", errors="strict")
    pages = text.split("\f")
    if pages and not pages[-1].strip():
        pages.pop()
    doc = fitz.open(args.pdf)
    if len(doc) != 307 or len(pages) != len(doc):
        raise SystemExit(f"PDF/extraction page mismatch: {len(doc)} / {len(pages)}")

    root = args.output
    figures = root / "figures"
    figures.mkdir(parents=True, exist_ok=True)
    images = []
    for n in IMAGE_PAGES:
        pix = doc[n - 1].get_pixmap(matrix=fitz.Matrix(2.5, 2.5), colorspace=fitz.csRGB, alpha=False)
        im = Image.frombytes("RGB", (pix.width, pix.height), pix.samples)
        path = figures / f"page-{n:03d}.jpg"
        im.save(path, format="JPEG", quality=88, optimize=True, subsampling=0)
        data = path.read_bytes()
        images.append({"page": n, "path": f"figures/{path.name}", "bytes": len(data), "sha256": sha256(data)})

    lines = [
        "# 那种可能性早已料及",
        "",
        "井上真伪著，东惠子译。",
        "",
        "> 本文件按原 PDF 页码提取其自带的 OCR 文字层，供检索和研究使用。",
        "> 原始识别结果含错字与排版错误；地图、目录和文字稀少的页面附有原页图像。",
        "> 全文未逐字人工校对。",
        "",
        "原 PDF 共 307 页，SHA-256：`" + EXPECTED_SOURCE_SHA256 + "`。",
        "",
    ]
    stats = []
    for n, raw in enumerate(pages, 1):
        page = raw.strip("\r\n")
        cjk = len(re.findall(r"[\u3400-\u9fff]", page))
        stats.append({"page": n, "characters": len(page), "cjk_characters": cjk, "sha256": sha256(page.encode("utf-8"))})
        lines.extend([f"## PDF 第 {n:03d} 页", ""])
        if n in IMAGE_PAGES:
            lines.extend([f"![原 PDF 第 {n} 页](figures/page-{n:03d}.jpg)", ""])
        if page:
            longest = max((len(m.group()) for m in re.finditer(r"`+", page)), default=0)
            fence = "`" * max(3, longest + 1)
            lines.extend([fence + "text", page, fence, ""])
        else:
            lines.extend(["（本页 OCR 文字层为空；原页图像见上方。）", ""])

    markdown = "\n".join(lines).encode("utf-8")
    path = root / "那种可能性早已料及-OCR.md"
    path.write_bytes(markdown)
    version = subprocess.run(["pdftotext", "-v"], capture_output=True, text=True, check=True)
    manifest = {
        "source_sha256": EXPECTED_SOURCE_SHA256,
        "source_bytes": len(source),
        "page_count": len(pages),
        "extracted_text_sha256": sha256(result.stdout),
        "markdown": {"path": path.name, "bytes": len(markdown), "sha256": sha256(markdown)},
        "extraction": {"command": "pdftotext -layout -enc UTF-8", "version": version.stderr.splitlines()[0], "pymupdf": fitz.VersionBind, "pillow": pillow_version, "platform": platform.platform(), "image_scale": 2.5, "jpeg_quality": 88},
        "ocr_empty_pages": [p["page"] for p in stats if p["characters"] == 0],
        "pages": stats,
        "images": images,
    }
    (root / "extraction-manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"pages": len(pages), "markdown_bytes": len(markdown), "markdown_sha256": sha256(markdown), "image_count": len(images), "image_bytes": sum(i["bytes"] for i in images), "empty_pages": manifest["ocr_empty_pages"]}, ensure_ascii=False))


if __name__ == "__main__":
    main()
