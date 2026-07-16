`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : sigma256
// Description : LOL-DOUBLE 256-bit word permutation sigma
//
// Paper:
// sigma(x15,...,x0)
//   = (x11,x6,x15,x14,x2,x8,x0,x9,
//      x4,x7,x10,x13,x1,x5,x12,x3)
//////////////////////////////////////////////////////////////////////////////////

module sigma256(
    input  wire [255:0] state_in,
    output wire [255:0] state_out
);

assign state_out = {
    state_in[191:176], // x11
    state_in[111:96],  // x6
    state_in[255:240], // x15
    state_in[239:224], // x14

    state_in[47:32],   // x2
    state_in[143:128], // x8
    state_in[15:0],    // x0
    state_in[159:144], // x9

    state_in[79:64],   // x4
    state_in[127:112], // x7
    state_in[175:160], // x10
    state_in[223:208], // x13

    state_in[31:16],   // x1
    state_in[95:80],   // x5
    state_in[207:192], // x12
    state_in[63:48]    // x3
};

endmodule