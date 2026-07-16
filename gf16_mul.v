
`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : gf16_mul
// Description : Loop-Free, Fully Unrolled GF(2^16) Multiplier
// Target      : Vivado / Cadence / FPGA Compatible
//////////////////////////////////////////////////////////////////////////////////

module gf16_mul(
    input  wire [15:0] a,
    input  wire [15:0] b,
    input  wire [3:0]  poly_sel,
    output wire [15:0] p
);

///////////////////////////////////////////////////////////////////////////
// Unrolled Conditional Term Generation
///////////////////////////////////////////////////////////////////////////
wire [31:0] m0  = b[0]  ? {16'd0, a}       : 32'd0;
wire [31:0] m1  = b[1]  ? {15'd0, a, 1'b0} : 32'd0;
wire [31:0] m2  = b[2]  ? {14'd0, a, 2'b0} : 32'd0;
wire [31:0] m3  = b[3]  ? {13'd0, a, 3'b0} : 32'd0;
wire [31:0] m4  = b[4]  ? {12'd0, a, 4'b0} : 32'd0;
wire [31:0] m5  = b[5]  ? {11'd0, a, 5'b0} : 32'd0;
wire [31:0] m6  = b[6]  ? {10'd0, a, 6'b0} : 32'd0;
wire [31:0] m7  = b[7]  ? {9'd0,  a, 7'b0} : 32'd0;
wire [31:0] m8  = b[8]  ? {8'd0,  a, 8'b0} : 32'd0;
wire [31:0] m9  = b[9]  ? {7'd0,  a, 9'b0} : 32'd0;
wire [31:0] m10 = b[10] ? {6'd0,  a, 10'b0}: 32'd0;
wire [31:0] m11 = b[11] ? {5'd0,  a, 11'b0}: 32'd0;
wire [31:0] m12 = b[12] ? {4'd0,  a, 12'b0}: 32'd0;
wire [31:0] m13 = b[13] ? {3'd0,  a, 13'b0}: 32'd0;
wire [31:0] m14 = b[14] ? {2'd0,  a, 14'b0}: 32'd0;
wire [31:0] m15 = b[15] ? {1'd0,  a, 15'b0}: 32'd0;

///////////////////////////////////////////////////////////////////////////
// 32-bit Intermediate Product Combination via Parallel XOR Tree
///////////////////////////////////////////////////////////////////////////
wire [31:0] product;

assign product = m0  ^ m1  ^ m2  ^ m3  ^ 
                 m4  ^ m5  ^ m6  ^ m7  ^ 
                 m8  ^ m9  ^ m10 ^ m11 ^ 
                 m12 ^ m13 ^ m14 ^ m15;

///////////////////////////////////////////////////////////////////////////
// Field Polynomial Reduction Layer
///////////////////////////////////////////////////////////////////////////
gf16_reduce u_reduce(
    .in(product),
    .poly_sel(poly_sel),
    .out(p)
);

endmodule