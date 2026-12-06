# Copyright (c) 2026 Warren Lee
# SPDX-License-Identifier: Apache-2.0
"""Build the Wokwi gate diagram from word_player.v using Yosys."""
import json
import subprocess
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "test/sim_build"
BUILD.mkdir(parents=True, exist_ok=True)
script = """read_verilog tools/word_player.v
synth -top tt_um_realwarrenlee_word_player -noabc
dffunmap
abc -g AND,OR,XOR,MUX
clean
write_json test/sim_build/wokwi-netlist.json
stat
"""
(BUILD / "wokwi.ys").write_text(script)
with (BUILD / "wokwi-synthesis.log").open("w") as log:
    subprocess.run(["yosys", "-s", str(BUILD / "wokwi.ys")], cwd=ROOT,
                   stdout=log, stderr=subprocess.STDOUT, check=True)
module = json.loads((BUILD / "wokwi-netlist.json").read_text())["modules"]["tt_um_realwarrenlee_word_player"]

interface = ROOT / "wokwi/interface.json"
if not interface.exists():
    diagram = json.loads((BUILD / "template-diagram.json").read_text())
    diagram["author"] = "Warren Lee"
    diagram["parts"] = [p for p in diagram["parts"] if p["id"] != "and1"]
    diagram["connections"] = [c for c in diagram["connections"]
        if not any(p.startswith("and1:") for p in c[:2])
        and not all(p.startswith(("ttin:IN", "ttout:OUT")) for p in c[:2])]
    for part in diagram["parts"]:
        if part["id"] == "clock1":
            part["attrs"]["frequency"] = "256"
        if part["id"] == "text1":
            part["attrs"]["text"] = "SW2 SW1: 00 HELLO | 01 HOPE | 10 COOL | 11 SOUL\nSW3: OFF normal, ON fast | SW4-8 unused"
            part["top"] = 80
        if part["id"] == "text2":
            part["attrs"]["text"] = "Automatic clock / manual Step"
        if part["id"] == "text3":
            part["attrs"]["text"] = "TINY WORD PLAYER\n1. Press Play, then tap RESET"
        if part["id"] == "text5":
            part["attrs"]["text"] = "One letter at a time; words repeat"
    interface.write_text(json.dumps(diagram, indent=2) + "\n")
diagram = json.loads(interface.read_text())

# Each supported Wokwi part maps directly to a Yosys primitive.
parts = {
    "$_AND_": ("wokwi-gate-and-2", {"A": "A", "B": "B", "Y": "OUT"}),
    "$_OR_": ("wokwi-gate-or-2", {"A": "A", "B": "B", "Y": "OUT"}),
    "$_XOR_": ("wokwi-gate-xor-2", {"A": "A", "B": "B", "Y": "OUT"}),
    "$_NOT_": ("wokwi-gate-not", {"A": "IN", "Y": "OUT"}),
    "$_MUX_": ("wokwi-mux-2", {"A": "A", "B": "B", "S": "SEL", "Y": "OUT"}),
    "$_DFF_P_": ("wokwi-flip-flop-d", {"C": "CLK", "D": "D", "Q": "Q"}),
}
drivers = {"0": "pwr2:GND", "1": "pwr1:VCC"}
ports = module["ports"]
for i, bit in enumerate(ports["ui_in"]["bits"]):
    drivers[bit] = f"ttin:IN{i}"
drivers[ports["clk"]["bits"][0]] = "ttin:CLK"
drivers[ports["rst_n"]["bits"][0]] = "ttin:RST_N"
sinks = []
cells = list(module["cells"].values())
unsupported = {c["type"] for c in cells} - parts.keys()
assert not unsupported, f"Unsupported primitives: {unsupported}"
for index, cell in enumerate(cells):
    part_type, pins = parts[cell["type"]]
    part_id = f"gate{index}"
    diagram["parts"].append({"type": part_type, "id": part_id,
        "left": (index % 12) * 153.6, "top": 250 + (index // 12) * 124.8, "attrs": {}})
    for port, bits in cell["connections"].items():
        assert len(bits) == 1
        pin = f"{part_id}:{pins[port]}"
        if cell["port_directions"][port] == "output":
            assert bits[0] not in drivers, f"Multiple drivers on {bits[0]}"
            drivers[bits[0]] = pin
        else:
            sinks.append((bits[0], pin))
for i, bit in enumerate(ports["uo_out"]["bits"]):
    sinks.append((bit, f"ttout:OUT{i}"))
for bit, pin in sinks:
    assert bit in drivers, f"Undriven input: {pin}"
    color = "blue" if pin.endswith(":CLK") else "green"
    diagram["connections"].append([drivers[bit], pin, color, []])
(ROOT / "wokwi/diagram.json").write_text(json.dumps(diagram, indent=2) + "\n")
print(f"Generated {len(cells)} logic parts: {dict(Counter(c['type'] for c in cells))}")
