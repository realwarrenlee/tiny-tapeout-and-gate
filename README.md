# Tiny Tapeout Word Player

A small Verilog circuit for the **Tiny Tapeout GF 26f** shuttle using the GlobalFoundries 180 nm process. Choose **HELLO**, **HOPE**, **COOL**, or **SOUL** with two switches and watch the word play one letter at a time on the existing seven-segment display.

[Source circuit](src/project.v) · [Build and precheck results](https://github.com/realwarrenlee/tiny-tapeout-word-player/actions) · [Project datasheet](docs/info.md)

## Circuit

DIP switches 1 and 2 select the word. Switch 3 selects normal or fast playback. A small clock divider advances the letter position, and a lookup table lights the appropriate display segments. The words repeat automatically; changing the selection restarts at the first letter.

![Tiny Tapeout ETR demo board with input switches, clock and reset buttons, and seven-segment display](docs/demo-board.png)

Demo-board reference supplied by the user: the input switches are on the left, and the single seven-segment display is on the right. The pictured breakout is labelled SKY130; this project's target is GF180. This board rendering illustrates the controls and display, rather than a manufactured or tested word-player chip.

A short blank separates every letter, including the two Ls in HELLO and the two Os in COOL. An extra blank slot separates repetitions. The display shows one character at a time, not a whole word at once. O looks like 0, and S looks like 5.

![RTL simulation showing HELLO, HOPE, COOL and SOUL letter by letter](docs/word-player.gif)

The GIF renders the segment outputs captured from the passing RTL simulation at normal speed. It demonstrates the four switch settings in turn; physical-board and chip-layout verification are separate.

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

1. Run the simulation from a checkout whose path has no spaces. Install Icarus Verilog, GNU Make, Python and `pip install -r test/requirements.txt`, then run `make -C test`.
2. The tests exercise every word at both speeds, checking every output cycle across two repetitions, including blanks and wraparound. They also check selection changes, reset, speed changes and unused pins.
3. On a demo board containing this manufactured design, select the project using Tiny Tapeout Commander, set its project clock to **256 Hz**, and enable manual DIP-switch inputs.
4. Turn switches 1–3 off and press project reset. Expect **HELLO**.
5. Try all four rows above, then toggle switch 3 to double the playback speed. Leave switches 4–8 off for simplicity.

With manual clock stepping, a normal-speed character slot takes 128 pulses; fast takes 64. If playback is too fast or too slow, check the project clock.

## Chip layout

The GF180 GDS workflow builds the Verilog top module and source file specified in `info.yaml` into a **1×1 tile**.

![Generated GF180 word-player tile layout](docs/word-player-layout.png)

The full word-player tile rendered by the GDS build, including filler and support cells. This is generated chip-layout artwork, not a microscope image. The [first word-player GDS build, precheck and viewer](https://github.com/realwarrenlee/tiny-tapeout-word-player/actions/runs/47627985135) passed. Check the latest main-branch run for the final repository revision.

[Explore the layout in 3D](https://gds-viewer.tinytapeout.com/?model=https://realwarrenlee.github.io/tiny-tapeout-word-player/tinytapeout.oas&pdk=gf180mcuD).

## Validation and submission

- RTL simulation: **2 tests passed**, covering all four words, both speeds, letter and word gaps, repetition, reset, input changes, and unused I/O.
- GDS build, Tiny Tapeout precheck and viewer: **passed** for the first word-player build linked above; final main-branch checks are available in Actions.
- 1×1 tile: built successfully. The local notes' 1,000-transistor target remains unverified; standard-cell counts are not transistor counts.
- Physical-board testing: not performed.
- Manufacturing submission: not performed.

The supplied workshop guide describes a Wokwi submission. This upgrade uses Verilog; confirm the workshop accepts that route before submitting the revision. A passing GitHub build is separate from manufacturing submission. After the new GDS build and precheck pass, inspect its layout and submit the intended revision through the Tiny Tapeout portal on **TTGF26f**.

## Repository

- [info.yaml](info.yaml): project metadata, 256 Hz clock and pin labels.
- [docs/info.md](docs/info.md): circuit operation and test instructions.
- [.github/workflows](.github/workflows): RTL tests, layout, precheck, viewer and documentation builds.
- [src/project.v](src/project.v): synchronizers, playback counter and segment lookup.
- [test/test.py](test/test.py): cycle-by-cycle functional regression.
- [tools/render_preview.py](tools/render_preview.py): regenerate the GIF after running the tests; requires Pillow (`pip install Pillow`).

To rebuild a changed circuit, update the Verilog, run the tests, push to **main**, and check **Actions → gds**. After GDS and precheck pass, submit a new revision through the portal.

## License

Project-specific circuit and documentation contributions are licensed under the [MIT License](LICENSE). Inherited Tiny Tapeout template files retain their Apache-2.0 license; its text is preserved in [LICENSE-APACHE](LICENSE-APACHE).
