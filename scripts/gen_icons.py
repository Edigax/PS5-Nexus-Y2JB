#!/usr/bin/env python3
"""Render full-bleed opaque src/icon0.png (512x512) from assets/icon.svg."""
import os
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
SVG = os.path.join(ROOT, "assets", "icon.svg")
OUT = os.path.join(ROOT, "src", "icon0.png")

with open(SVG, "r", encoding="utf-8") as f:
    square_src = re.sub(r'\s+(?:rx|ry)="[^"]+"', "", f.read(), count=2)

with tempfile.NamedTemporaryFile("w", suffix=".svg", delete=False, encoding="utf-8") as tf:
    tf.write(square_src)
    tmp_square = tf.name

try:
    if shutil.which("rsvg-convert"):
        data = subprocess.run(
            ["rsvg-convert", "-w", "512", "-h", "512", tmp_square],
            check=True,
            stdout=subprocess.PIPE,
        ).stdout
    elif sys.platform == "darwin" and shutil.which("qlmanage"):
        tmp = tempfile.mkdtemp(prefix="nexusy2jb-")
        tmp_svg = os.path.join(tmp, os.urandom(4).hex() + ".svg")
        shutil.copyfile(tmp_square, tmp_svg)
        subprocess.run(["qlmanage", "-t", "-s", "512", "-o", tmp, tmp_svg], check=True, stdout=subprocess.DEVNULL)
        with open(tmp_svg + ".png", "rb") as f:
            data = f.read()
        shutil.rmtree(tmp, ignore_errors=True)
    else:
        sys.exit("Need rsvg-convert or macOS qlmanage")
finally:
    os.remove(tmp_square)

with open(OUT, "wb") as f:
    f.write(data)
print(f"Wrote {os.path.relpath(OUT, ROOT)} ({len(data)} bytes)")
