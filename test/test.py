# Copyright (c) 2026 Warren Lee
# SPDX-License-Identifier: Apache-2.0
import cocotb
import json
from pathlib import Path
from cocotb.triggers import Timer

WORDS = ("HELLO", "HOPE", "COOL", "SOUL")
# Independent list of illuminated bars, rather than the RTL lookup values.
BARS = {"H": "bcefg", "E": "adefg", "L": "def", "O": "abcdef",
        "P": "abefg", "C": "adef", "S": "acdfg", "U": "bcdef"}


def pattern(letter):
    return sum(1 << (ord(bar) - ord("a")) for bar in BARS[letter])


async def cycle(dut):
    dut.clk.value = 0
    await Timer(5, unit="us")
    dut.clk.value = 1
    await Timer(5, unit="us")


async def reset(dut, switches):
    dut.ui_in.value = switches
    dut.rst_n.value = 0
    for _ in range(3):
        await cycle(dut)
    assert int(dut.uo_out.value) == 0
    dut.rst_n.value = 1
    for _ in range(4):
        await cycle(dut)


@cocotb.test()
async def playback(dut):
    dut.ena.value = 1
    dut.uio_in.value = 0
    preview = []
    for fast in range(2):
        tick_cycles = 16 if fast else 32
        slot_cycles = 4 * tick_cycles
        for selection, word in enumerate(WORDS):
            switches = selection | (fast << 2)
            await reset(dut, switches)
            # Restart at an observable word change, including HELLO.
            dut.ui_in.value = switches ^ 1
            for _ in range(4):
                await cycle(dut)
            dut.ui_in.value = switches
            for _ in range(3):
                await cycle(dut)
            for elapsed in range(2 * (len(word) + 1) * slot_cycles):
                slot = (elapsed // slot_cycles) % (len(word) + 1)
                lit = elapsed % slot_cycles < 3 * tick_cycles
                expected = pattern(word[slot]) if slot < len(word) and lit else 0
                assert int(dut.uo_out.value) == expected, (word, fast, elapsed)
                assert int(dut.uio_oe.value) == 0
                assert int(dut.uio_out.value) == 0
                if not fast and elapsed < (len(word) + 1) * slot_cycles and elapsed % tick_cycles == 0:
                    preview.append({"word": word, "selection": selection,
                                    "segments": int(dut.uo_out.value)})
                await cycle(dut)
    Path("sim_build/preview.json").write_text(json.dumps(preview), encoding="utf-8")


@cocotb.test()
async def controls(dut):
    dut.ena.value = 1
    dut.uio_in.value = 255
    await reset(dut, 0)
    for _ in range(150):
        await cycle(dut)
    dut.ui_in.value = 3
    for _ in range(3):
        await cycle(dut)
    assert int(dut.uo_out.value) == pattern("S")
    # Unused inputs do not affect timing or output.
    dut.ui_in.value = 0xFB
    for _ in range(40):
        await cycle(dut)
        assert int(dut.uo_out.value) == pattern("S")
    await reset(dut, 3)
    assert int(dut.uo_out.value) == pattern("S")
    dut.ui_in.value = 7
    seen = set()
    for _ in range(400):
        await cycle(dut)
        seen.add(int(dut.uo_out.value))
    assert seen == {0, pattern("S"), pattern("O"), pattern("U"), pattern("L")}
