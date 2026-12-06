# Copyright (c) 2026 Warren Lee
# SPDX-License-Identifier: Apache-2.0
"""Refresh Wokwi's exported circuit, or check that the saved circuit matches."""
import argparse
import json
import re
from pathlib import Path
from urllib.request import Request, urlopen

root = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--check", action="store_true")
args = parser.parse_args()
project_id = re.search(r'wokwi_id:\s*"(\d+)"', (root / "info.yaml").read_text()).group(1)
files = {f"src/tt_um_wokwi_{project_id}.v": "verilog",
         "wokwi/diagram.json": "diagram.json"}
for local, endpoint in files.items():
    request = Request(f"https://wokwi.com/api/projects/{project_id}/{endpoint}",
                      headers={"User-Agent": "TinyTapeout-WordPlayer/1.0"})
    with urlopen(request, timeout=30) as response:
        text = response.read().decode("utf-8").replace("\r\n", "\n")
    path = root / local
    if args.check:
        saved = path.read_text()
        # Wokwi and Python serialize fractional canvas positions differently.
        def diagram_json(value):
            return json.loads(value, parse_float=lambda n: round(float(n), 6))
        matches = diagram_json(saved) == diagram_json(text) if endpoint.endswith("json") else saved == text
        if not matches:
            raise SystemExit(f"Saved Wokwi circuit differs from {local}; run tools/fetch_wokwi.py and retest.")
    else:
        path.write_text(text, encoding="utf-8")
    print(f"{'Verified' if args.check else 'Updated'} {local}")
