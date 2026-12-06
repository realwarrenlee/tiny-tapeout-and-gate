// Copyright (c) 2026 Warren Lee
// SPDX-License-Identifier: Apache-2.0
`default_nettype none
module tt_um_realwarrenlee_word_player (
    input wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input wire ena,
    input wire clk,
    input wire rst_n
);
    reg [2:0] controls_meta, controls;
    reg [1:0] message;
    reg [4:0] divider;
    reg [1:0] phase;
    reg [2:0] position;
    reg [6:0] segments;

    // Synchronize physical switches before using them in the playback logic.
    always @(posedge clk) begin
        if (!rst_n) begin
            controls_meta <= 0;
            controls <= 0;
        end else begin
            controls_meta <= ui_in[2:0];
            controls <= controls_meta;
        end
    end

    wire tick = controls[2] ? divider[3:0] == 4'd15 : divider == 5'd31;
    wire [2:0] end_position = message == 0 ? 3'd5 : 3'd4;
    always @(posedge clk) begin
        if (!rst_n) begin
            message <= 0;
            divider <= 0;
            phase <= 0;
            position <= 0;
        end else if (message != controls[1:0]) begin
            message <= controls[1:0];
            divider <= 0;
            phase <= 0;
            position <= 0;
        end else if (tick) begin
            divider <= 0;
            phase <= phase + 2'd1;
            if (phase == 3)
                position <= position == end_position ? 3'd0 : position + 3'd1;
        end else begin
            divider <= divider + 5'd1;
        end
    end

    // Bits gfedcba: OUT0 is the top bar, OUT6 the middle bar.
    localparam [6:0] H = 7'b1110110, E = 7'b1111001,
                     L = 7'b0111000, O = 7'b0111111,
                     P = 7'b1110011, C = 7'b0111001,
                     S = 7'b1101101, U = 7'b0111110;
    always @* begin
        segments = 0;
        case (message)
            2'd0: case (position)
                0: segments = H;
                1: segments = E;
                2, 3: segments = L;
                4: segments = O;
                default: segments = 0;
            endcase
            2'd1: case (position)
                0: segments = H;
                1: segments = O;
                2: segments = P;
                3: segments = E;
                default: segments = 0;
            endcase
            2'd2: case (position)
                0: segments = C;
                1, 2: segments = O;
                3: segments = L;
                default: segments = 0;
            endcase
            2'd3: case (position)
                0: segments = S;
                1: segments = O;
                2: segments = U;
                3: segments = L;
                default: segments = 0;
            endcase
        endcase
    end
    // Three ticks lit, one blank; one extra blank slot separates words.
    assign uo_out = {1'b0, (rst_n && phase != 3) ? segments : 7'b0};
    assign uio_out = 0;
    assign uio_oe = 0;
    wire _unused = &{ena, ui_in[7:3], uio_in, 1'b0};
endmodule
