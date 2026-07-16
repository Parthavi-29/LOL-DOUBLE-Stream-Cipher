`timescale 1ns / 1ps
`include "lol2_defines.vh"

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : lambda
// Description : 128-bit lambda() Transformation Block wrapping Cx Layer
// Target      : Vivado / Cadence / FPGA Compatible
//////////////////////////////////////////////////////////////////////////////////

module lambda(
    input  wire [`REG_W-1:0] state_in,
    output wire [`REG_W-1:0] state_out
);

///////////////////////////////////////////////////////////////////////////
// Core Cx Transformation Layer Instantiation
///////////////////////////////////////////////////////////////////////////
cx_transform u_cx (
    .state_in  (state_in),
    .state_out (state_out)
);

endmodule