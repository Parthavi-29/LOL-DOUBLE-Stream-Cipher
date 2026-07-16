`timescale 1ns / 1ps
`include "lol2_defines.vh"

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : keystream_gen
// Description : Paper-Based Filter Function and Keystream Generator Matrix
// Target      : Vivado / Cadence / FPGA Compatible
//////////////////////////////////////////////////////////////////////////////////

module keystream_gen(
    input  wire [`REG_W-1:0]      l0,
    input  wire [`REG_W-1:0]      l1,
    input  wire [`REG_W-1:0]      n0,
    input  wire [`REG_W-1:0]      n1,
    input  wire [`REG_W-1:0]      s0,
    input  wire [`REG_W-1:0]      s1,
    input  wire [`REG_W-1:0]      s2,
    input  wire [`REG_W-1:0]      s3,
    output wire [`OUTPUT_W-1:0]   keystream
);

///////////////////////////////////////////////////////////////////////////
// R-Function Transformation Tap Wires
///////////////////////////////////////////////////////////////////////////
wire [`REG_W-1:0] r_s1;
wire [`REG_W-1:0] r_s3;

///////////////////////////////////////////////////////////////////////////
// Parallel R-Function Tap Instantiations
///////////////////////////////////////////////////////////////////////////
r_function R1(
    .state_in(s1),
    .state_out(r_s1)
);

r_function R3(
    .state_in(s3),
    .state_out(r_s3)
);


///////////////////////////////////////////////////////////////////////////
// LOL2.0-DOUBLE Output Combination Matrix
///////////////////////////////////////////////////////////////////////////
wire [`REG_W-1:0] z0;
wire [`REG_W-1:0] z1;

assign z0 = r_s1 ^ n0;
assign z1 = r_s3 ^ n1;
///////////////////////////////////////////////////////////////////////////
// Final Keystream Concatenation (256-bit Segment Generation)
///////////////////////////////////////////////////////////////////////////
assign keystream = {z0, z1};

endmodule