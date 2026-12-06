// SPDX-License-Identifier: Apache-2.0
// Tiny Tapeout's Wokwi primitive models, limited to the parts used here.
`default_nettype none
(* keep_hierarchy *)
module and_cell(input wire a, b, output wire out);
    assign out = a & b;
endmodule
(* keep_hierarchy *)
module or_cell(input wire a, b, output wire out);
    assign out = a | b;
endmodule
(* keep_hierarchy *)
module xor_cell(input wire a, b, output wire out);
    assign out = a ^ b;
endmodule
(* keep_hierarchy *)
module not_cell(input wire in, output wire out);
    assign out = !in;
endmodule
(* keep_hierarchy *)
module mux_cell(input wire a, b, sel, output wire out);
    assign out = sel ? b : a;
endmodule
(* keep_hierarchy *)
module dff_cell(input wire clk, d, output reg q, output wire notq);
    assign notq = !q;
    always @(posedge clk) q <= d;
endmodule
