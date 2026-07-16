`timescale 1ns / 1ps

`include "lol2_defines.vh"

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : shiftrows
// Description : AES ShiftRows matching LOL paper byte mapping
//
// Paper AES state mapping:
//   [ b0   b4   b8   b12 ]
//   [ b1   b5   b9   b13 ]
//   [ b2   b6   b10  b14 ]
//   [ b3   b7   b11  b15 ]
//////////////////////////////////////////////////////////////////////////////////

module shiftrows (
    input  wire [`REG_W-1:0] state_in,
    output wire [`REG_W-1:0] state_out
);

wire [7:0] b15 = state_in[127:120];
wire [7:0] b14 = state_in[119:112];
wire [7:0] b13 = state_in[111:104];
wire [7:0] b12 = state_in[103:96];

wire [7:0] b11 = state_in[95:88];
wire [7:0] b10 = state_in[87:80];
wire [7:0] b9  = state_in[79:72];
wire [7:0] b8  = state_in[71:64];

wire [7:0] b7  = state_in[63:56];
wire [7:0] b6  = state_in[55:48];
wire [7:0] b5  = state_in[47:40];
wire [7:0] b4  = state_in[39:32];

wire [7:0] b3  = state_in[31:24];
wire [7:0] b2  = state_in[23:16];
wire [7:0] b1  = state_in[15:8];
wire [7:0] b0  = state_in[7:0];

// After AES ShiftRows:
//   [ b0   b4   b8   b12 ]
//   [ b5   b9   b13  b1  ]
//   [ b10  b14  b2   b6  ]
//   [ b15  b3   b7   b11 ]

assign state_out = {
    b11, b6,  b1,  b12,
    b7,  b2,  b13, b8,
    b3,  b14, b9,  b4,
    b15, b10, b5,  b0
};

endmodule