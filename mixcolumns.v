`timescale 1ns / 1ps
`include "lol2_defines.vh"

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : mixcolumns
// Description : AES MixColumns Transformation (True Column-Major Mapping)
// Target      : Vivado / Cadence / FPGA Compatible
//////////////////////////////////////////////////////////////////////////////////

module mixcolumns (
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

wire [7:0] mc15; wire [7:0] mc14; wire [7:0] mc13; wire [7:0] mc12;
wire [7:0] mc11; wire [7:0] mc10; wire [7:0] mc9;  wire [7:0] mc8;
wire [7:0] mc7;  wire [7:0] mc6;  wire [7:0] mc5;  wire [7:0] mc4;
wire [7:0] mc3;  wire [7:0] mc2;  wire [7:0] mc1;  wire [7:0] mc0;

///////////////////////////////////////////////////////////////////////////
// Input Byte Extraction
///////////////////////////////////////////////////////////////////////////
assign b15 = state_in[127:120]; assign b14 = state_in[119:112];
assign b13 = state_in[111:104]; assign b12 = state_in[103:96];
assign b11 = state_in[95:88];   assign b10 = state_in[87:80];
assign b9  = state_in[79:72];   assign b8  = state_in[71:64];
assign b7  = state_in[63:56];   assign b6  = state_in[55:48];
assign b5  = state_in[47:40];   assign b4  = state_in[39:32];
assign b3  = state_in[31:24];   assign b2  = state_in[23:16];
assign b1  = state_in[15:8];    assign b0  = state_in[7:0];

///////////////////////////////////////////////////////////////////////////
// GF(2^8) Product Wires
///////////////////////////////////////////////////////////////////////////
wire [7:0] b15_x2, b15_x3, b14_x2, b14_x3, b13_x2, b13_x3, b12_x2, b12_x3;
wire [7:0] b11_x2, b11_x3, b10_x2, b10_x3, b9_x2,  b9_x3,  b8_x2,  b8_x3;
wire [7:0] b7_x2,  b7_x3,  b6_x2,  b6_x3,  b5_x2,  b5_x3,  b4_x2,  b4_x3;
wire [7:0] b3_x2,  b3_x3,  b2_x2,  b2_x3,  b1_x2,  b1_x3,  b0_x2,  b0_x3;

///////////////////////////////////////////////////////////////////////////
// Instantiations - Column 0 (b15, b14, b13, b12)
///////////////////////////////////////////////////////////////////////////
gf_mult2 u_b15_x2 (.data_in(b15), .data_out(b15_x2));
gf_mult3 u_b15_x3 (.data_in(b15), .data_out(b15_x3));
gf_mult2 u_b14_x2 (.data_in(b14), .data_out(b14_x2));
gf_mult3 u_b14_x3 (.data_in(b14), .data_out(b14_x3));
gf_mult2 u_b13_x2 (.data_in(b13), .data_out(b13_x2));
gf_mult3 u_b13_x3 (.data_in(b13), .data_out(b13_x3));
gf_mult2 u_b12_x2 (.data_in(b12), .data_out(b12_x2));
gf_mult3 u_b12_x3 (.data_in(b12), .data_out(b12_x3));

///////////////////////////////////////////////////////////////////////////
// Instantiations - Column 1 (b11, b10, b9, b8)
///////////////////////////////////////////////////////////////////////////
gf_mult2 u_b11_x2 (.data_in(b11), .data_out(b11_x2));
gf_mult3 u_b11_x3 (.data_in(b11), .data_out(b11_x3));
gf_mult2 u_b10_x2 (.data_in(b10), .data_out(b10_x2));
gf_mult3 u_b10_x3 (.data_in(b10), .data_out(b10_x3));
gf_mult2 u_b9_x2  (.data_in(b9),  .data_out(b9_x2));
gf_mult3 u_b9_x3  (.data_in(b9),  .data_out(b9_x3));
gf_mult2 u_b8_x2  (.data_in(b8),  .data_out(b8_x2));
gf_mult3 u_b8_x3  (.data_in(b8),  .data_out(b8_x3));

///////////////////////////////////////////////////////////////////////////
// Instantiations - Column 2 (b7, b6, b5, b4)
///////////////////////////////////////////////////////////////////////////
gf_mult2 u_b7_x2 (.data_in(b7), .data_out(b7_x2));
gf_mult3 u_b7_x3 (.data_in(b7), .data_out(b7_x3));
gf_mult2 u_b6_x2 (.data_in(b6), .data_out(b6_x2));
gf_mult3 u_b6_x3 (.data_in(b6), .data_out(b6_x3));
gf_mult2 u_b5_x2 (.data_in(b5), .data_out(b5_x2));
gf_mult3 u_b5_x3 (.data_in(b5), .data_out(b5_x3));
gf_mult2 u_b4_x2 (.data_in(b4), .data_out(b4_x2));
gf_mult3 u_b4_x3 (.data_in(b4), .data_out(b4_x3));

///////////////////////////////////////////////////////////////////////////
// Instantiations - Column 3 (b3, b2, b1, b0)
///////////////////////////////////////////////////////////////////////////
gf_mult2 u_b3_x2 (.data_in(b3), .data_out(b3_x2));
gf_mult3 u_b3_x3 (.data_in(b3), .data_out(b3_x3));
gf_mult2 u_b2_x2 (.data_in(b2), .data_out(b2_x2));
gf_mult3 u_b2_x3 (.data_in(b2), .data_out(b2_x3));
gf_mult2 u_b1_x2 (.data_in(b1), .data_out(b1_x2));
gf_mult3 u_b1_x3 (.data_in(b1), .data_out(b1_x3));
gf_mult2 u_b0_x2 (.data_in(b0), .data_out(b0_x2));
gf_mult3 u_b0_x3 (.data_in(b0), .data_out(b0_x3));

///////////////////////////////////////////////////////////////////////////
// MixColumns Logic - Paper AES State Mapping
//
// AES state:
//   [ b0   b4   b8   b12 ]
//   [ b1   b5   b9   b13 ]
//   [ b2   b6   b10  b14 ]
//   [ b3   b7   b11  b15 ]
///////////////////////////////////////////////////////////////////////////

// Column 0: b0,b1,b2,b3
assign mc0 = b0_x2 ^ b1_x3 ^ b2    ^ b3;
assign mc1 = b0    ^ b1_x2 ^ b2_x3 ^ b3;
assign mc2 = b0    ^ b1    ^ b2_x2 ^ b3_x3;
assign mc3 = b0_x3 ^ b1    ^ b2    ^ b3_x2;

// Column 1: b4,b5,b6,b7
assign mc4 = b4_x2 ^ b5_x3 ^ b6    ^ b7;
assign mc5 = b4    ^ b5_x2 ^ b6_x3 ^ b7;
assign mc6 = b4    ^ b5    ^ b6_x2 ^ b7_x3;
assign mc7 = b4_x3 ^ b5    ^ b6    ^ b7_x2;

// Column 2: b8,b9,b10,b11
assign mc8  = b8_x2 ^ b9_x3  ^ b10     ^ b11;
assign mc9  = b8    ^ b9_x2  ^ b10_x3  ^ b11;
assign mc10 = b8    ^ b9     ^ b10_x2  ^ b11_x3;
assign mc11 = b8_x3 ^ b9     ^ b10     ^ b11_x2;

// Column 3: b12,b13,b14,b15
assign mc12 = b12_x2 ^ b13_x3 ^ b14     ^ b15;
assign mc13 = b12    ^ b13_x2 ^ b14_x3  ^ b15;
assign mc14 = b12    ^ b13    ^ b14_x2  ^ b15_x3;
assign mc15 = b12_x3 ^ b13    ^ b14     ^ b15_x2;
///////////////////////////////////////////////////////////////////////////
// Output Byte Combination
///////////////////////////////////////////////////////////////////////////
assign state_out = {
    mc15, mc14, mc13, mc12,
    mc11, mc10, mc9,  mc8,
    mc7,  mc6,  mc5,  mc4,
    mc3,  mc2,  mc1,  mc0
};

endmodule