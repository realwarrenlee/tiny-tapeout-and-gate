## How it works

A clocked Wokwi logic circuit shows HELLO, HOPE, COOL or SOUL one character at a time on the demo board's seven-segment display. DIP switches 1 and 2 select the word; switch 3 selects normal or fast playback. Switches 4–8 are ignored. The circuit uses 135 logic components, including 18 D flip-flops sharing one external clock.

| ui[1] (switch 2) | ui[0] (switch 1) | Word |
| --- | --- | --- |
| 0 | 0 | HELLO |
| 0 | 1 | HOPE |
| 1 | 0 | COOL |
| 1 | 1 | SOUL |

The project clock must be **256 Hz** for the documented timing. At normal speed, a letter is lit for 96 clock cycles (375 ms) and blank for 32 cycles (125 ms). Fast mode halves these periods. A full blank character slot follows each word, so the pause after the last letter is 625 ms normally or 312.5 ms in fast mode. Words repeat continuously.

Outputs 0–6 drive segments a–g, active high. Output 7 (decimal point) stays low. O uses the same segments as 0, and S the same segments as 5. Unused bidirectional outputs and their enables stay low. Reset is synchronous active low for the state registers; the display is blank while rst_n is low. Hold reset for at least one rising clock edge. After reset is released, the selected word starts once the switch synchronizers settle.

Changing the message restarts at its first letter after synchronization (three rising edges for a stable new input). Speed changes take effect without restarting. Physical switch bounce can briefly select another word; playback restarts and settles with the final switch setting.

## How to test

Open [the saved Wokwi project](https://wokwi.com/projects/482647048576742401), press Play and tap RESET. Try all four message selections and both speeds. There should be no electrical-rule warnings.

For automated verification, install Icarus Verilog, GNU Make and the packages in test/requirements.txt. From a checkout path without spaces, run `python tools/fetch_wokwi.py --check` and `make -C test`. These tests use Wokwi's exported circuit, checking every output cycle of two repetitions for each word at both speeds, plus mid-playback selection changes, reset, speed changes, ignored inputs and safe unused I/O.

On hardware containing this design, select the project in Commander, set the project clock to **256 Hz**, and configure manual switch inputs. Start with switches 1–3 off, reset the project, and verify HELLO. Try every message selection in the table, then turn switch 3 on and verify twice-speed playback. Confirm the repeated letters in HELLO and COOL have visible blank gaps. Switches 4–8 must have no effect.

## External hardware

None beyond the compatible Tiny Tapeout demo board, its switches and seven-segment display. Manufacturing requires a successful GDS build, precheck and separate portal submission.
