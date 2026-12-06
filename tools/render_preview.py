# Copyright (c) 2026 Warren Lee
# SPDX-License-Identifier: Apache-2.0
"""Render checked RTL samples: pip install Pillow; python tools/render_preview.py."""
import json
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[1]
samples = json.loads((ROOT / "test/sim_build/preview.json").read_text())


def font(size):
    for name in ("DejaVuSans.ttf", "C:/Windows/Fonts/segoeui.ttf"):
        try:
            return ImageFont.truetype(name, size)
        except OSError:
            pass
    return ImageFont.load_default(size=size)


frames = []
for sample in samples:
    frame = Image.new("RGB", (640, 460), "#101b23")
    draw = ImageDraw.Draw(frame)
    draw.text((32, 24), "TINY WORD PLAYER", font=font(25), fill="#f4f6f0")
    draw.text((32, 62), "HELLO  /  HOPE  /  COOL  /  SOUL", font=font(16), fill="#9eafb8")
    draw.rounded_rectangle((230, 103, 410, 350), radius=18, fill="#080e12")
    # a, b, c, d, e, f, g in the actual output-pin order.
    bars = [(269, 123, 371, 136), (373, 139, 386, 218),
            (373, 235, 386, 314), (269, 317, 371, 330),
            (254, 235, 267, 314), (254, 139, 267, 218),
            (269, 220, 371, 233)]
    for bit, bounds in enumerate(bars):
        lit = sample["segments"] & (1 << bit)
        draw.rounded_rectangle(bounds, radius=5, fill="#b7f36b" if lit else "#19251c")
    draw.ellipse((391, 320, 398, 327), fill="#19251c")
    selection = sample["selection"]
    label = f'SW2: {"ON" if selection & 2 else "OFF"}    SW1: {"ON" if selection & 1 else "OFF"}    |    {sample["word"]}'
    draw.text((320, 377), label, anchor="mm", font=font(19), fill="#f4f6f0")
    draw.text((320, 415), "RTL simulation  |  256 Hz clock  |  normal speed",
              anchor="mm", font=font(15), fill="#9eafb8")
    frames.append(frame)

output = ROOT / "docs/word-player.gif"
frames[0].save(output, save_all=True, append_images=frames[1:],
               duration=[120 if i % 2 == 0 else 130 for i in range(len(frames))],
               loop=0, disposal=2, optimize=False)
print(f"Rendered {len(samples)} simulated samples to {output}")
