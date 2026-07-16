`timescale 1ns / 1ps
`include "lol2_defines.vh"

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : sigma
// Description : Implements the 16-bit word permutation σ() over a 128-bit state
// Target      : Vivado / Cadence / FPGA Compatible
//////////////////////////////////////////////////////////////////////////////////

module sigma(
    input  wire [`REG_W-1:0] state_in,
    output wire [`REG_W-1:0] state_out
);

//---------------------------------------------------------------------
// Split 128-bit input into eight 16-bit words
//---------------------------------------------------------------------
wire [15:0] x7;
wire [15:0] x6;
wire [15:0] x5;
wire [15:0] x4;
wire [15:0] x3;
wire [15:0] x2;
wire [15:0] x1;
wire [15:0] x0;

assign x7 = state_in[127:112];
assign x6 = state_in[111:96];
assign x5 = state_in[95:80];
assign x4 = state_in[79:64];
assign x3 = state_in[63:48];
assign x2 = state_in[47:32];
assign x1 = state_in[31:16];
assign x0 = state_in[15:0];

//---------------------------------------------------------------------
// σ() Permutation Routing Matrix
//---------------------------------------------------------------------
assign state_out = {
    x5,
    x0,
    x3,
    x6,
    x4,
    x7,
    x2,
    x1
};

endmodule