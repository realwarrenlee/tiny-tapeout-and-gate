# Tiny Tapeout Word Player

A small Wokwi logic circuit for the **Tiny Tapeout GF 26f** shuttle using the GlobalFoundries 180 nm process. Choose **HELLO**, **HOPE**, **COOL**, or **SOUL** with two switches and watch the word play one letter at a time on the existing seven-segment display.

[Simulate the circuit](https://wokwi.com/projects/482647048576742401) · [Build and precheck results](https://github.com/realwarrenlee/tiny-tapeout-word-player/actions) · [Project datasheet](docs/info.md)

## Circuit

DIP switches 1 and 2 select the word. Switch 3 selects normal or fast playback. A small clock divider advances the letter position, and a lookup table lights the appropriate display segments. The words repeat automatically; changing the selection restarts at the first letter.

The saved Wokwi circuit contains **135 logic components**: 18 D flip-flops, 66 AND gates, 26 OR gates, 9 XOR gates, 14 NOT gates and 2 multiplexers. All flip-flops share the external clock. The green Tiny Tapeout input/output blocks mark the chip boundary; the switches, display and clock generator are the test hardware outside it.

![Tiny Tapeout ETR demo board with input switches, clock and reset buttons, and seven-segment display](docs/demo-board.png)

Demo-board reference supplied by the user: the input switches are on the left, and the single seven-segment display is on the right. The pictured breakout is labelled SKY130; this project's target is GF180. This board rendering illustrates the controls and display, rather than a manufactured or tested word-player chip.

A short blank separates every letter, including the two Ls in HELLO and the two Os in COOL. An extra blank slot separates repetitions. The display shows one character at a time, not a whole word at once. O looks like 0, and S looks like 5.

![RTL simulation showing HELLO, HOPE, COOL and SOUL letter by letter](docs/word-player.gif)

The GIF renders the segment outputs captured from the passing simulation of Wokwi's exported circuit at normal speed. It demonstrates the four switch settings in turn; physical-board and chip-layout verification are separate.

At a **256 Hz project clock**, normal playback lights each letter for **375 ms**, followed by **125 ms blank**. The last letter is followed by **625 ms blank** before the word repeats. Fast playback halves these times. No external components are required.

## Pinout

| Pin | Function |
| --- | --- |
| ui[0] | Message bit 0, DIP switch 1 |
| ui[1] | Message bit 1, DIP switch 2 |
| ui[2] | Speed, DIP switch 3: OFF = normal, ON = fast |
| ui[3]–ui[7] | Unused; ignored |
| uo[0]–uo[6] | Display segments a, b, c, d, e, f, g; high = lit |
| uo[7] | Decimal point, always off |
| uio[0]–uio[7] | Unused; output enables held low |
| clk | External project clock, 256 Hz |
| rst_n | Active-low reset; blanks the display while held, then restarts playback |

The reset and clock are separate from the eight input switches. Inputs are synchronized through two flip-flop stages. Switches are not debounced; playback settles after the final selection settles.

## Truth table

| Switch 2 / ui[1] | Switch 1 / ui[0] | Repeating sequence |
| --- | --- | --- |
| OFF | OFF | H → E → L → L → O → pause |
| OFF | ON | H → O → P → E → pause |
| ON | OFF | C → O → O → L → pause |
| ON | ON | S → O → U → L → pause |

Switch 3 controls speed independently of this table.

## Try it

1. Open the [Wokwi project](https://wokwi.com/projects/482647048576742401), press **Play**, then tap **RESET**. The clock generator is already set to 256 Hz, with automatic clocking selected. Move the clock slide switch to the other position to use the manual Step button.
2. Try all four switch selections in the table above. Toggle switch 3 to change speed. Check that the repeated letters in HELLO and COOL have visible gaps.
3. On a demo board containing this manufactured design, select the project using Tiny Tapeout Commander, set its project clock to **256 Hz**, and enable manual DIP-switch inputs.
4. Turn switches 1–3 off and press project reset. Expect **HELLO**.
5. Try all four rows above, then toggle switch 3 to double the playback speed. Leave switches 4–8 off for simplicity.

With manual clock stepping, a normal-speed character slot takes 128 pulses; fast takes 64. If playback is too fast or too slow, check the project clock.

For automated verification, use a checkout path without spaces. Install Icarus Verilog, GNU Make, Python and `pip install -r test/requirements.txt`, then run `python tools/fetch_wokwi.py --check` and `make -C test`. The tests exercise every output cycle across two repetitions of every word at both speeds, plus selection changes, reset and unused pins.

## Chip layout

The GF180 GDS workflow fetches the saved circuit from the Wokwi project ID in `info.yaml` and builds it into a **1×1 tile**. The generated top module is `tt_um_wokwi_482647048576742401`.

![Generated GF180 word-player tile layout from the Wokwi circuit](docs/word-player-layout.png)

The full tile rendered by the [Wokwi-based GDS build](https://github.com/realwarrenlee/tiny-tapeout-word-player/actions/runs/47630555294), including filler and support cells. This is generated chip-layout artwork, not a microscope image. The GDS build and viewer passed; the linked run records the precheck result. Check Actions for the latest main-branch revision.

[Explore the layout in 3D](https://gds-viewer.tinytapeout.com/?model=https://realwarrenlee.github.io/tiny-tapeout-word-player/tinytapeout.oas&pdk=gf180mcuD).

## Validation and submission

- Wokwi simulation: starts without electrical-rule warnings.
- Wokwi-export simulation: **2 tests passed**, covering all four words, both speeds, letter and word gaps, repetition, reset, input changes, and unused I/O.
- Wokwi-based GDS build and viewer: **passed**, with the generated layout shown above. Precheck results and the latest main-branch status are recorded in Actions.
- 1×1 tile: built successfully. The local notes' 1,000-transistor target remains unverified; standard-cell counts are not transistor counts.
- Physical-board testing: not performed.
- Manufacturing submission: not performed.

Use the [Wokwi submission form for TTGF26f](https://app.tinytapeout.com/projects/create/wokwi?shuttle=ttgf26f) with the saved Wokwi URL, or update the existing portal project from this repository. A passing GitHub build is separate from manufacturing submission. After the GDS build and precheck pass, inspect the layout and submit the intended revision through the portal on **TTGF26f**.

## Repository

- [info.yaml](info.yaml): project metadata, 256 Hz clock and pin labels.
- [docs/info.md](docs/info.md): circuit operation and test instructions.
- [.github/workflows](.github/workflows): RTL tests, layout, precheck, viewer and documentation builds.
- [wokwi/diagram.json](wokwi/diagram.json): saved Wokwi circuit, including the test switches and display.
- [src/tt_um_wokwi_482647048576742401.v](src/tt_um_wokwi_482647048576742401.v): Wokwi's exported chip circuit, used by the tests.
- [src/cells.v](src/cells.v): models for the six Wokwi primitive types used here.
- [test/test.py](test/test.py): cycle-by-cycle functional regression.
- [tools/fetch_wokwi.py](tools/fetch_wokwi.py): refresh or verify the exported circuit and diagram against the saved Wokwi project.
- [tools/word_player.v](tools/word_player.v) and [tools/build_wokwi.py](tools/build_wokwi.py): readable authoring source and Yosys conversion into Wokwi gates. They are not the manufacturing source; the saved Wokwi project is.
- [tools/render_preview.py](tools/render_preview.py): regenerate the GIF after running the tests; requires Pillow (`pip install Pillow`).

To rebuild a changed circuit, save it in Wokwi, run `python tools/fetch_wokwi.py`, run the tests, push to **main**, and check **Actions → gds**. CI verifies that the tested snapshot matches the saved Wokwi project. After GDS and precheck pass, submit a new revision through the portal.

To regenerate the Wokwi gates from the readable authoring source, install Yosys and run `python tools/build_wokwi.py`, replace the Wokwi editor's `diagram.json` with `wokwi/diagram.json`, save, then refresh the export and retest as above. `wokwi/interface.json` preserves the workshop's switches, display and green I/O blocks.

## License

This project's source code, tests, tools and documentation are licensed under the [Apache License 2.0](LICENSE-APACHE). Inherited Tiny Tapeout template files retain their Apache-2.0 license.
