"""Restore binary assets that are stored as Base64 in docs/binaries.b64.json.

Run from anywhere:
    python scripts/restore-binaries.py
"""
import base64
import json
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MANIFEST = os.path.join(ROOT, "docs", "binaries.b64.json")

with open(MANIFEST, "r", encoding="utf-8") as f:
    assets = json.load(f)

for path, encoded in assets.items():
    target = os.path.join(ROOT, *path.split("/"))
    os.makedirs(os.path.dirname(target), exist_ok=True)
    with open(target, "wb") as f:
        f.write(base64.b64decode(encoded))
    print("[+] Restored", path)
