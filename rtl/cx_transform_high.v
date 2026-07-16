`timescale 1ns / 1ps
`include "lol2_defines.vh"

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : cx_transform_high
// Description : Upper-half C× Transformation (H1) - Unified Context
// Target      : Vivado / Cadence / FPGA Compatible
//////////////////////////////////////////////////////////////////////////////////

module cx_transform_high(
    input  wire [`REG_W-1:0] state_in,
    output wire [`REG_W-1:0] state_out
);

///////////////////////////////////////////////////////////////////////////
// Split into eight 16-bit words
///////////////////////////////////////////////////////////////////////////
wire [15:0] w7; wire [15:0] w6; wire [15:0] w5; wire [15:0] w4;
wire [15:0] w3; wire [15:0] w2; wire [15:0] w1; wire [15:0] w0;

assign w7 = state_in[127:112];
assign w6 = state_in[111:96];
assign w5 = state_in[95:80];
assign w4 = state_in[79:64];
assign w3 = state_in[63:48];
assign w2 = state_in[47:32];
assign w1 = state_in[31:16];
assign w0 = state_in[15:0];

///////////////////////////////////////////////////////////////////////////
// Outputs
///////////////////////////////////////////////////////////////////////////
wire [15:0] c7; wire [15:0] c6; wire [15:0] c5; wire [15:0] c4;
wire [15:0] c3; wire [15:0] c2; wire [15:0] c1; wire [15:0] c0;

///////////////////////////////////////////////////////////////////////////
// C× Multipliers - Sharing the same global reduction context
///////////////////////////////////////////////////////////////////////////
gf16_mul m7 (
    .a(w7),
    .b(16'h0002),
    .poly_sel(4'd15),
    .p(c7)
);

gf16_mul m6 (
    .a(w6),
    .b(16'h0002),
    .poly_sel(4'd14),
    .p(c6)
);

gf16_mul m5 (
    .a(w5),
    .b(16'h0002),
    .poly_sel(4'd13),
    .p(c5)
);

gf16_mul m4 (
    .a(w4),
    .b(16'h0002),
    .poly_sel(4'd12),
    .p(c4)
);

gf16_mul m3 (
    .a(w3),
    .b(16'h0002),
    .poly_sel(4'd11),
    .p(c3)
);

gf16_mul m2 (
    .a(w2),
    .b(16'h0002),
    .poly_sel(4'd10),
    .p(c2)
);

gf16_mul m1 (
    .a(w1),
    .b(16'h0002),
    .poly_sel(4'd9),
    .p(c1)
);

gf16_mul m0 (
    .a(w0),
    .b(16'h0002),
    .poly_sel(4'd8),
    .p(c0)
);

///////////////////////////////////////////////////////////////////////////
// Combine
///////////////////////////////////////////////////////////////////////////
assign state_out = {
    c7,
    c6,
    c5,
    c4,
    c3,
    c2,
    c1,
    c0
};

endmodule