`timescale 1ns / 1ps
`include "lol2_defines.vh"

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : cx_transform
// Description : Cx Transformation (Corrected Global Reduction Context)
// Target      : Vivado / Cadence / FPGA Compatible
//////////////////////////////////////////////////////////////////////////////////

module cx_transform(
    input  wire [`REG_W-1:0] state_in,
    output wire [`REG_W-1:0] state_out
);

///////////////////////////////////////////////////////////////////////////
// Split input into eight 16-bit words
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
// GF(2^16) Multiplication Outputs
///////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////
// GF(2^16) C× Multiplication
// C0× : α7 ... α0
///////////////////////////////////////////////////////////////////////////

wire [15:0] c7,c6,c5,c4,c3,c2,c1,c0;

gf16_mul m7 (
    .a(w7),
    .b(16'h0002),
    .poly_sel(4'd7),
    .p(c7)
);

gf16_mul m6 (
    .a(w6),
    .b(16'h0002),
    .poly_sel(4'd6),
    .p(c6)
);

gf16_mul m5 (
    .a(w5),
    .b(16'h0002),
    .poly_sel(4'd5),
    .p(c5)
);

gf16_mul m4 (
    .a(w4),
    .b(16'h0002),
    .poly_sel(4'd4),
    .p(c4)
);

gf16_mul m3 (
    .a(w3),
    .b(16'h0002),
    .poly_sel(4'd3),
    .p(c3)
);

gf16_mul m2 (
    .a(w2),
    .b(16'h0002),
    .poly_sel(4'd2),
    .p(c2)
);

gf16_mul m1 (
    .a(w1),
    .b(16'h0002),
    .poly_sel(4'd1),
    .p(c1)
);

gf16_mul m0 (
    .a(w0),
    .b(16'h0002),
    .poly_sel(4'd0),
    .p(c0)
);

///////////////////////////////////////////////////////////////////////////
// Combine Output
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