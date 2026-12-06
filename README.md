# Tiny Tapeout AND Gate

A two-input AND gate designed in Wokwi and built for the **Tiny Tapeout GF 26f** shuttle using the GlobalFoundries 180 nm process. The main output turns on only when both inputs are high.

[Simulate the circuit](https://wokwi.com/projects/482634239650811905) · [Build and precheck results](https://github.com/realwarrenlee/tiny-tapeout-and-gate/actions/runs/47613366576) · [Project datasheet](docs/info.md)

## Circuit

DIP switches 1 and 2 feed the AND gate through the Tiny Tapeout input block. Its output connects to OUT0, which drives the top segment of the display. The image shows both inputs high and the top segment lit.

![Wokwi AND gate circuit with both inputs high](docs/42135c613bdc07bd.jpeg)

## Pinout

| Pin | Function |
| --- | --- |
| ui[0] | Input A, DIP switch 1 |
| ui[1] | Input B, DIP switch 2 |
| uo[0] | A AND B, top display segment |
| ui[4]–ui[7] | Pass-through inputs retained from the workshop template |
| uo[4]–uo[7] | Mirror the corresponding inputs 4–7 |
| ui[2]–ui[3], uo[1]–uo[3] | Unused |

This is a combinational design: it does not use the clock or reset.

## Truth table

| A | B | OUT0 |
| --- | --- | --- |
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

## Try it

1. Open the [Wokwi project](https://wokwi.com/projects/482634239650811905) and press **Play**.
2. Toggle DIP switches **1** and **2** through all four input combinations. You can select the switch block and use the number keys.
3. Compare the top display segment with the truth table. It should light only for **11**.
4. Switches 5–8 demonstrate the template's pass-through connections to outputs 4–7.

On a Tiny Tapeout demo board, select this design after it has been manufactured, then apply the same inputs and check output 0.

## Chip layout

The generated layout contains one AND standard cell and seven buffer/delay cells, excluding filler and tap cells. The build reports 0.508% utilisation and 790 µm of wire length.

### Full tile and routing

All layout screenshots below are uncropped captures at their original **1172 × 581** resolution, including the viewer labels and key instructions. Click an image to open its full-size file.

The complete tile, viewed from above with filler cells hidden. The horizontal and vertical metal grid spans the tile; the functional logic occupies a small area near the top.

[![Full chip tile from above, with routing visible and filler cells hidden](docs/0a7f9cb1b1cb24bd.jpeg)](docs/0a7f9cb1b1cb24bd.jpeg)

The same full tile in perspective, with filler cells hidden so the routing grid remains visible.

[![Full chip tile and routing in perspective](docs/f918d3a5e604631d.jpeg)](docs/f918d3a5e604631d.jpeg)

### AND cell: top view

[![Top-down close-up of the AND standard cell, with filler cells and top-level routing hidden](docs/04101daab560e4f1.jpeg)](docs/04101daab560e4f1.jpeg)

The close-up isolates the `gf180mcu_fd_sc_mcu7t5v0__and2_1` cell. Blue metal connections, pink polysilicon, and the underlying device regions are visible. Filler cells and top-level routing are hidden to expose the gate structure.

### AND cell: perspective view

A second angle makes the stacked layers and connections easier to distinguish. This is a rendered layout view, not a microscope image.

[![Perspective close-up of the AND standard cell showing its stacked layers](docs/00dd6833971c11a2.jpeg)](docs/00dd6833971c11a2.jpeg)

[Explore the full layout in 3D](https://gds-viewer.tinytapeout.com/?model=https://realwarrenlee.github.io/tiny-tapeout-and-gate/tinytapeout.oas&pdk=gf180mcuD).

## Validation and submission

- All four AND truth-table cases were verified in Wokwi.
- The GDS build and viewer generation passed.
- All **13 Tiny Tapeout prechecks** passed for commit [48054d1](https://github.com/realwarrenlee/tiny-tapeout-and-gate/commit/48054d10668960bc85a23a6fb071a6335aec1dc0).
- Manufacturing submission is pending the workshop coupon and final submission.

## Repository

- [info.yaml](info.yaml): project metadata and pin labels.
- [docs/info.md](docs/info.md): circuit operation and test instructions.
- [.github/workflows](.github/workflows): layout and documentation builds.
- [src](src): template source files; the build fetches the circuit netlist from the Wokwi project specified in info.yaml.

To rebuild a changed circuit, save it in Wokwi and run **Actions → gds → Run workflow**. After the build and precheck pass, submit the new revision through the Tiny Tapeout portal.

## License

Project-specific circuit and documentation contributions are licensed under the [MIT License](LICENSE). Inherited files from the [Tiny Tapeout GF Wokwi template](https://github.com/TinyTapeout/ttgf-wokwi-template) retain their Apache-2.0 license; its text is preserved in [LICENSE-APACHE](LICENSE-APACHE).
