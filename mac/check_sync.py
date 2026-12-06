#!/usr/bin/env python3
"""Check that each Karabiner rule .json file matches its .yml source.

Usage: python3 check_sync.py capslock mouse
Needs PyYAML (pip install pyyaml).
"""
import json
import sys
from pathlib import Path

import yaml

here = Path(__file__).resolve().parent
stale = []
for rule in sys.argv[1:]:
    source = yaml.safe_load((here / f"{rule}.yml").read_text(encoding="utf-8"))
    built = json.loads((here / f"{rule}.json").read_text(encoding="utf-8"))
    if source != built:
        stale.append(rule)

for rule in stale:
    print(f"{rule}.json is out of date with {rule}.yml: run `make compile`")
if stale:
    sys.exit(1)
print("All rule files are in sync.")
