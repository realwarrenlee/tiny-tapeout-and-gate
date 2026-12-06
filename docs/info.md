## How it works

This combinational circuit computes uo[0] = ui[0] AND ui[1]. Inputs A and B are ui[0] and ui[1]. The output is high only when both inputs are high.

The workshop template pass-through connections are retained: uo[4] through uo[7] mirror ui[4] through ui[7]. Inputs ui[2] and ui[3] are unused. Outputs uo[1] through uo[3] have no connected logic in the Wokwi circuit and are unused. Clock and reset are not used.

## How to test

In Wokwi, start the simulation. DIP switches 1 and 2 control A and B; the top display segment shows the AND output.

| A | B | uo[0] |
|---|---|-------|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

On the Tiny Tapeout demo board, select this project and apply the same input combinations. Compare output 0 with the table. Inputs 4 through 7 should appear unchanged on outputs 4 through 7.

## External hardware

No additional hardware is required beyond the Tiny Tapeout demo board and its input switches and output indicators.
