`timescale 1ns / 1ps
`include "lol2_defines.vh"

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : subbytes
// Description : AES SubBytes Transformation (Fully Unrolled)
// Target      : Vivado / Cadence / FPGA Compatible
//////////////////////////////////////////////////////////////////////////////////

module subbytes (
    input  wire [`REG_W-1:0] state_in,
    output wire [`REG_W-1:0] state_out
);

///////////////////////////////////////////////////////////////////////////
// Internal Byte Signals
///////////////////////////////////////////////////////////////////////////
wire [7:0] b15; wire [7:0] b14; wire [7:0] b13; wire [7:0] b12;
wire [7:0] b11; wire [7:0] b10; wire [7:0] b9;  wire [7:0] b8;
wire [7:0] b7;  wire [7:0] b6;  wire [7:0] b5;  wire [7:0] b4;
wire [7:0] b3;  wire [7:0] b2;  wire [7:0] b1;  wire [7:0] b0;

wire [7:0] sb15; wire [7:0] sb14; wire [7:0] sb13; wire [7:0] sb12;
wire [7:0] sb11; wire [7:0] sb10; wire [7:0] sb9;  wire [7:0] sb8;
wire [7:0] sb7;  wire [7:0] sb6;  wire [7:0] sb5;  wire [7:0] sb4;
wire [7:0] sb3;  wire [7:0] sb2;  wire [7:0] sb1;  wire [7:0] sb0;

///////////////////////////////////////////////////////////////////////////
// Input Byte Extraction
///////////////////////////////////////////////////////////////////////////
assign b15 = state_in[127:120];
assign b14 = state_in[119:112];
assign b13 = state_in[111:104];
assign b12 = state_in[103:96];

assign b11 = state_in[95:88];
assign b10 = state_in[87:80];
assign b9  = state_in[79:72];
assign b8  = state_in[71:64];

assign b7  = state_in[63:56];
assign b6  = state_in[55:48];
assign b5  = state_in[47:40];
assign b4  = state_in[39:32];

assign b3  = state_in[31:24];
assign b2  = state_in[23:16];
assign b1  = state_in[15:8];
assign b0  = state_in[7:0];

///////////////////////////////////////////////////////////////////////////
// AES S-Box Instantiations
///////////////////////////////////////////////////////////////////////////
aes_sbox sbox15 (.byte_in(b15), .byte_out(sb15));
aes_sbox sbox14 (.byte_in(b14), .byte_out(sb14));
aes_sbox sbox13 (.byte_in(b13), .byte_out(sb13));
aes_sbox sbox12 (.byte_in(b12), .byte_out(sb12));

aes_sbox sbox11 (.byte_in(b11), .byte_out(sb11));
aes_sbox sbox10 (.byte_in(b10), .byte_out(sb10));
aes_sbox sbox9  (.byte_in(b9),  .byte_out(sb9));
aes_sbox sbox8  (.byte_in(b8),  .byte_out(sb8));

aes_sbox sbox7  (.byte_in(b7),  .byte_out(sb7));
aes_sbox sbox6  (.byte_in(b6),  .byte_out(sb6));
aes_sbox sbox5  (.byte_in(b5),  .byte_out(sb5));
aes_sbox sbox4  (.byte_in(b4),  .byte_out(sb4));

aes_sbox sbox3  (.byte_in(b3),  .byte_out(sb3));
aes_sbox sbox2  (.byte_in(b2),  .byte_out(sb2));
aes_sbox sbox1  (.byte_in(b1),  .byte_out(sb1));
aes_sbox sbox0  (.byte_in(b0),  .byte_out(sb0));

///////////////////////////////////////////////////////////////////////////
// Output Byte Combination
///////////////////////////////////////////////////////////////////////////
assign state_out = {
    sb15, sb14, sb13, sb12,
    sb11, sb10, sb9,  sb8,
    sb7,  sb6,  sb5,  sb4,
    sb3,  sb2,  sb1,  sb0
};

endmodule