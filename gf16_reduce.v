`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : gf16_reduce
// Description : GF(2^16) Reduction (Mathematically Correct Shift-and-Reduce)
// Style       : Structural / Textbook RTL
// Target      : Vivado / Cadence / FPGA
//////////////////////////////////////////////////////////////////////////////////
module gf16_reduce(
    input  wire [31:0] in,
    input  wire [3:0]  poly_sel,
    output wire [15:0] out
);

///////////////////////////////////////////////////////////////////////////
// Stage Inputs
///////////////////////////////////////////////////////////////////////////
wire [31:0] s31;
wire [31:0] s30;
wire [31:0] s29;
wire [31:0] s28;
wire [31:0] s27;
wire [31:0] s26;
wire [31:0] s25;
wire [31:0] s24;
wire [31:0] s23;
wire [31:0] s22;
wire [31:0] s21;
wire [31:0] s20;
wire [31:0] s19;
wire [31:0] s18;
wire [31:0] s17;
wire [31:0] s16;

assign s31 = in;

///////////////////////////////////////////////////////////////////////////
// Stage 31 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s30_g0;
wire [31:0] s30_g1;
wire [31:0] s30_g2;
wire [31:0] s30_g3;
wire [31:0] s30_g4;
wire [31:0] s30_g5;
wire [31:0] s30_g6;
wire [31:0] s30_g7;
wire [31:0] s30_g8;
wire [31:0] s30_g9;
wire [31:0] s30_g10;
wire [31:0] s30_g11;
wire [31:0] s30_g12;
wire [31:0] s30_g13;
wire [31:0] s30_g14;
wire [31:0] s30_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s30_g0[31] = 1'b0;
assign s30_g0[30] = s31[30];
assign s30_g0[29] = s31[29];
assign s30_g0[28] = s31[28] ^ s31[31];
assign s30_g0[27] = s31[27] ^ s31[31];
assign s30_g0[26] = s31[26];
assign s30_g0[25] = s31[25] ^ s31[31];
assign s30_g0[24] = s31[24];
assign s30_g0[23] = s31[23] ^ s31[31];
assign s30_g0[22] = s31[22] ^ s31[31];
assign s30_g0[21] = s31[21] ^ s31[31];
assign s30_g0[20] = s31[20];
assign s30_g0[19] = s31[19];
assign s30_g0[18] = s31[18] ^ s31[31];
assign s30_g0[17] = s31[17];
assign s30_g0[16] = s31[16];
assign s30_g0[15] = s31[15] ^ s31[31];
assign s30_g0[14] = s31[14];
assign s30_g0[13] = s31[13];
assign s30_g0[12] = s31[12];
assign s30_g0[11] = s31[11];
assign s30_g0[10] = s31[10];
assign s30_g0[9]  = s31[9];
assign s30_g0[8]  = s31[8];
assign s30_g0[7]  = s31[7];
assign s30_g0[6]  = s31[6];
assign s30_g0[5]  = s31[5];
assign s30_g0[4]  = s31[4];
assign s30_g0[3]  = s31[3];
assign s30_g0[2]  = s31[2];
assign s30_g0[1]  = s31[1];
assign s30_g0[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s30_g1[31] = 1'b0;
assign s30_g1[30] = s31[30] ^ s31[31];
assign s30_g1[29] = s31[29];
assign s30_g1[28] = s31[28];
assign s30_g1[27] = s31[27] ^ s31[31];
assign s30_g1[26] = s31[26];
assign s30_g1[25] = s31[25] ^ s31[31];
assign s30_g1[24] = s31[24];
assign s30_g1[23] = s31[23] ^ s31[31];
assign s30_g1[22] = s31[22];
assign s30_g1[21] = s31[21];
assign s30_g1[20] = s31[20] ^ s31[31];
assign s30_g1[19] = s31[19];
assign s30_g1[18] = s31[18] ^ s31[31];
assign s30_g1[17] = s31[17];
assign s30_g1[16] = s31[16] ^ s31[31];
assign s30_g1[15] = s31[15] ^ s31[31];
assign s30_g1[14] = s31[14];
assign s30_g1[13] = s31[13];
assign s30_g1[12] = s31[12];
assign s30_g1[11] = s31[11];
assign s30_g1[10] = s31[10];
assign s30_g1[9]  = s31[9];
assign s30_g1[8]  = s31[8];
assign s30_g1[7]  = s31[7];
assign s30_g1[6]  = s31[6];
assign s30_g1[5]  = s31[5];
assign s30_g1[4]  = s31[4];
assign s30_g1[3]  = s31[3];
assign s30_g1[2]  = s31[2];
assign s30_g1[1]  = s31[1];
assign s30_g1[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s30_g2[31] = 1'b0;
assign s30_g2[30] = s31[30] ^ s31[31];
assign s30_g2[29] = s31[29] ^ s31[31];
assign s30_g2[28] = s31[28];
assign s30_g2[27] = s31[27] ^ s31[31];
assign s30_g2[26] = s31[26];
assign s30_g2[25] = s31[25] ^ s31[31];
assign s30_g2[24] = s31[24];
assign s30_g2[23] = s31[23];
assign s30_g2[22] = s31[22] ^ s31[31];
assign s30_g2[21] = s31[21];
assign s30_g2[20] = s31[20] ^ s31[31];
assign s30_g2[19] = s31[19] ^ s31[31];
assign s30_g2[18] = s31[18];
assign s30_g2[17] = s31[17];
assign s30_g2[16] = s31[16];
assign s30_g2[15] = s31[15] ^ s31[31];
assign s30_g2[14] = s31[14];
assign s30_g2[13] = s31[13];
assign s30_g2[12] = s31[12];
assign s30_g2[11] = s31[11];
assign s30_g2[10] = s31[10];
assign s30_g2[9]  = s31[9];
assign s30_g2[8]  = s31[8];
assign s30_g2[7]  = s31[7];
assign s30_g2[6]  = s31[6];
assign s30_g2[5]  = s31[5];
assign s30_g2[4]  = s31[4];
assign s30_g2[3]  = s31[3];
assign s30_g2[2]  = s31[2];
assign s30_g2[1]  = s31[1];
assign s30_g2[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s30_g3[31] = 1'b0;
assign s30_g3[30] = s31[30];
assign s30_g3[29] = s31[29] ^ s31[31];
assign s30_g3[28] = s31[28];
assign s30_g3[27] = s31[27];
assign s30_g3[26] = s31[26] ^ s31[31];
assign s30_g3[25] = s31[25];
assign s30_g3[24] = s31[24] ^ s31[31];
assign s30_g3[23] = s31[23];
assign s30_g3[22] = s31[22] ^ s31[31];
assign s30_g3[21] = s31[21];
assign s30_g3[20] = s31[20] ^ s31[31];
assign s30_g3[19] = s31[19] ^ s31[31];
assign s30_g3[18] = s31[18];
assign s30_g3[17] = s31[17] ^ s31[31];
assign s30_g3[16] = s31[16];
assign s30_g3[15] = s31[15] ^ s31[31];
assign s30_g3[14] = s31[14];
assign s30_g3[13] = s31[13];
assign s30_g3[12] = s31[12];
assign s30_g3[11] = s31[11];
assign s30_g3[10] = s31[10];
assign s30_g3[9]  = s31[9];
assign s30_g3[8]  = s31[8];
assign s30_g3[7]  = s31[7];
assign s30_g3[6]  = s31[6];
assign s30_g3[5]  = s31[5];
assign s30_g3[4]  = s31[4];
assign s30_g3[3]  = s31[3];
assign s30_g3[2]  = s31[2];
assign s30_g3[1]  = s31[1];
assign s30_g3[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s30_g4[31] = 1'b0;
assign s30_g4[30] = s31[30] ^ s31[31];
assign s30_g4[29] = s31[29];
assign s30_g4[28] = s31[28] ^ s31[31];
assign s30_g4[27] = s31[27];
assign s30_g4[26] = s31[26];
assign s30_g4[25] = s31[25];
assign s30_g4[24] = s31[24] ^ s31[31];
assign s30_g4[23] = s31[23];
assign s30_g4[22] = s31[22] ^ s31[31];
assign s30_g4[21] = s31[21];
assign s30_g4[20] = s31[20];
assign s30_g4[19] = s31[19] ^ s31[31];
assign s30_g4[18] = s31[18];
assign s30_g4[17] = s31[17];
assign s30_g4[16] = s31[16];
assign s30_g4[15] = s31[15] ^ s31[31];
assign s30_g4[14] = s31[14];
assign s30_g4[13] = s31[13];
assign s30_g4[12] = s31[12];
assign s30_g4[11] = s31[11];
assign s30_g4[10] = s31[10];
assign s30_g4[9]  = s31[9];
assign s30_g4[8]  = s31[8];
assign s30_g4[7]  = s31[7];
assign s30_g4[6]  = s31[6];
assign s30_g4[5]  = s31[5];
assign s30_g4[4]  = s31[4];
assign s30_g4[3]  = s31[3];
assign s30_g4[2]  = s31[2];
assign s30_g4[1]  = s31[1];
assign s30_g4[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s30_g5[31] = 1'b0;
assign s30_g5[30] = s31[30];
assign s30_g5[29] = s31[29] ^ s31[31];
assign s30_g5[28] = s31[28] ^ s31[31];
assign s30_g5[27] = s31[27] ^ s31[31];
assign s30_g5[26] = s31[26] ^ s31[31];
assign s30_g5[25] = s31[25] ^ s31[31];
assign s30_g5[24] = s31[24] ^ s31[31];
assign s30_g5[23] = s31[23];
assign s30_g5[22] = s31[22] ^ s31[31];
assign s30_g5[21] = s31[21] ^ s31[31];
assign s30_g5[20] = s31[20] ^ s31[31];
assign s30_g5[19] = s31[19];
assign s30_g5[18] = s31[18] ^ s31[31];
assign s30_g5[17] = s31[17] ^ s31[31];
assign s30_g5[16] = s31[16];
assign s30_g5[15] = s31[15] ^ s31[31];
assign s30_g5[14] = s31[14];
assign s30_g5[13] = s31[13];
assign s30_g5[12] = s31[12];
assign s30_g5[11] = s31[11];
assign s30_g5[10] = s31[10];
assign s30_g5[9]  = s31[9];
assign s30_g5[8]  = s31[8];
assign s30_g5[7]  = s31[7];
assign s30_g5[6]  = s31[6];
assign s30_g5[5]  = s31[5];
assign s30_g5[4]  = s31[4];
assign s30_g5[3]  = s31[3];
assign s30_g5[2]  = s31[2];
assign s30_g5[1]  = s31[1];
assign s30_g5[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s30_g6[31] = 1'b0;
assign s30_g6[30] = s31[30] ^ s31[31];
assign s30_g6[29] = s31[29];
assign s30_g6[28] = s31[28] ^ s31[31];
assign s30_g6[27] = s31[27];
assign s30_g6[26] = s31[26];
assign s30_g6[25] = s31[25];
assign s30_g6[24] = s31[24] ^ s31[31];
assign s30_g6[23] = s31[23] ^ s31[31];
assign s30_g6[22] = s31[22];
assign s30_g6[21] = s31[21];
assign s30_g6[20] = s31[20];
assign s30_g6[19] = s31[19] ^ s31[31];
assign s30_g6[18] = s31[18] ^ s31[31];
assign s30_g6[17] = s31[17];
assign s30_g6[16] = s31[16] ^ s31[31];
assign s30_g6[15] = s31[15] ^ s31[31];
assign s30_g6[14] = s31[14];
assign s30_g6[13] = s31[13];
assign s30_g6[12] = s31[12];
assign s30_g6[11] = s31[11];
assign s30_g6[10] = s31[10];
assign s30_g6[9]  = s31[9];
assign s30_g6[8]  = s31[8];
assign s30_g6[7]  = s31[7];
assign s30_g6[6]  = s31[6];
assign s30_g6[5]  = s31[5];
assign s30_g6[4]  = s31[4];
assign s30_g6[3]  = s31[3];
assign s30_g6[2]  = s31[2];
assign s30_g6[1]  = s31[1];
assign s30_g6[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s30_g7[31] = 1'b0;
assign s30_g7[30] = s31[30];
assign s30_g7[29] = s31[29] ^ s31[31];
assign s30_g7[28] = s31[28] ^ s31[31];
assign s30_g7[27] = s31[27] ^ s31[31];
assign s30_g7[26] = s31[26] ^ s31[31];
assign s30_g7[25] = s31[25] ^ s31[31];
assign s30_g7[24] = s31[24];
assign s30_g7[23] = s31[23];
assign s30_g7[22] = s31[22] ^ s31[31];
assign s30_g7[21] = s31[21];
assign s30_g7[20] = s31[20] ^ s31[31];
assign s30_g7[19] = s31[19];
assign s30_g7[18] = s31[18];
assign s30_g7[17] = s31[17];
assign s30_g7[16] = s31[16];
assign s30_g7[15] = s31[15] ^ s31[31];
assign s30_g7[14] = s31[14];
assign s30_g7[13] = s31[13];
assign s30_g7[12] = s31[12];
assign s30_g7[11] = s31[11];
assign s30_g7[10] = s31[10];
assign s30_g7[9]  = s31[9];
assign s30_g7[8]  = s31[8];
assign s30_g7[7]  = s31[7];
assign s30_g7[6]  = s31[6];
assign s30_g7[5]  = s31[5];
assign s30_g7[4]  = s31[4];
assign s30_g7[3]  = s31[3];
assign s30_g7[2]  = s31[2];
assign s30_g7[1]  = s31[1];
assign s30_g7[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s30_g8[31] = 1'b0;
assign s30_g8[30] = s31[30] ^ s31[31];
assign s30_g8[29] = s31[29] ^ s31[31];
assign s30_g8[28] = s31[28];
assign s30_g8[27] = s31[27];
assign s30_g8[26] = s31[26];
assign s30_g8[25] = s31[25] ^ s31[31];
assign s30_g8[24] = s31[24];
assign s30_g8[23] = s31[23] ^ s31[31];
assign s30_g8[22] = s31[22];
assign s30_g8[21] = s31[21] ^ s31[31];
assign s30_g8[20] = s31[20];
assign s30_g8[19] = s31[19] ^ s31[31];
assign s30_g8[18] = s31[18];
assign s30_g8[17] = s31[17];
assign s30_g8[16] = s31[16] ^ s31[31];
assign s30_g8[15] = s31[15] ^ s31[31];
assign s30_g8[14] = s31[14];
assign s30_g8[13] = s31[13];
assign s30_g8[12] = s31[12];
assign s30_g8[11] = s31[11];
assign s30_g8[10] = s31[10];
assign s30_g8[9]  = s31[9];
assign s30_g8[8]  = s31[8];
assign s30_g8[7]  = s31[7];
assign s30_g8[6]  = s31[6];
assign s30_g8[5]  = s31[5];
assign s30_g8[4]  = s31[4];
assign s30_g8[3]  = s31[3];
assign s30_g8[2]  = s31[2];
assign s30_g8[1]  = s31[1];
assign s30_g8[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s30_g9[31] = 1'b0;
assign s30_g9[30] = s31[30];
assign s30_g9[29] = s31[29] ^ s31[31];
assign s30_g9[28] = s31[28] ^ s31[31];
assign s30_g9[27] = s31[27] ^ s31[31];
assign s30_g9[26] = s31[26] ^ s31[31];
assign s30_g9[25] = s31[25] ^ s31[31];
assign s30_g9[24] = s31[24];
assign s30_g9[23] = s31[23] ^ s31[31];
assign s30_g9[22] = s31[22] ^ s31[31];
assign s30_g9[21] = s31[21] ^ s31[31];
assign s30_g9[20] = s31[20];
assign s30_g9[19] = s31[19];
assign s30_g9[18] = s31[18];
assign s30_g9[17] = s31[17] ^ s31[31];
assign s30_g9[16] = s31[16];
assign s30_g9[15] = s31[15] ^ s31[31];
assign s30_g9[14] = s31[14];
assign s30_g9[13] = s31[13];
assign s30_g9[12] = s31[12];
assign s30_g9[11] = s31[11];
assign s30_g9[10] = s31[10];
assign s30_g9[9]  = s31[9];
assign s30_g9[8]  = s31[8];
assign s30_g9[7]  = s31[7];
assign s30_g9[6]  = s31[6];
assign s30_g9[5]  = s31[5];
assign s30_g9[4]  = s31[4];
assign s30_g9[3]  = s31[3];
assign s30_g9[2]  = s31[2];
assign s30_g9[1]  = s31[1];
assign s30_g9[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s30_g10[31] = 1'b0;
assign s30_g10[30] = s31[30];
assign s30_g10[29] = s31[29];
assign s30_g10[28] = s31[28];
assign s30_g10[27] = s31[27];
assign s30_g10[26] = s31[26] ^ s31[31];
assign s30_g10[25] = s31[25] ^ s31[31];
assign s30_g10[24] = s31[24];
assign s30_g10[23] = s31[23] ^ s31[31];
assign s30_g10[22] = s31[22] ^ s31[31];
assign s30_g10[21] = s31[21];
assign s30_g10[20] = s31[20];
assign s30_g10[19] = s31[19];
assign s30_g10[18] = s31[18];
assign s30_g10[17] = s31[17];
assign s30_g10[16] = s31[16] ^ s31[31];
assign s30_g10[15] = s31[15] ^ s31[31];
assign s30_g10[14] = s31[14];
assign s30_g10[13] = s31[13];
assign s30_g10[12] = s31[12];
assign s30_g10[11] = s31[11];
assign s30_g10[10] = s31[10];
assign s30_g10[9]  = s31[9];
assign s30_g10[8]  = s31[8];
assign s30_g10[7]  = s31[7];
assign s30_g10[6]  = s31[6];
assign s30_g10[5]  = s31[5];
assign s30_g10[4]  = s31[4];
assign s30_g10[3]  = s31[3];
assign s30_g10[2]  = s31[2];
assign s30_g10[1]  = s31[1];
assign s30_g10[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s30_g11[31] = 1'b0;
assign s30_g11[30] = s31[30] ^ s31[31];
assign s30_g11[29] = s31[29];
assign s30_g11[28] = s31[28] ^ s31[31];
assign s30_g11[27] = s31[27] ^ s31[31];
assign s30_g11[26] = s31[26];
assign s30_g11[25] = s31[25];
assign s30_g11[24] = s31[24] ^ s31[31];
assign s30_g11[23] = s31[23];
assign s30_g11[22] = s31[22] ^ s31[31];
assign s30_g11[21] = s31[21] ^ s31[31];
assign s30_g11[20] = s31[20] ^ s31[31];
assign s30_g11[19] = s31[19];
assign s30_g11[18] = s31[18] ^ s31[31];
assign s30_g11[17] = s31[17];
assign s30_g11[16] = s31[16] ^ s31[31];
assign s30_g11[15] = s31[15] ^ s31[31];
assign s30_g11[14] = s31[14];
assign s30_g11[13] = s31[13];
assign s30_g11[12] = s31[12];
assign s30_g11[11] = s31[11];
assign s30_g11[10] = s31[10];
assign s30_g11[9]  = s31[9];
assign s30_g11[8]  = s31[8];
assign s30_g11[7]  = s31[7];
assign s30_g11[6]  = s31[6];
assign s30_g11[5]  = s31[5];
assign s30_g11[4]  = s31[4];
assign s30_g11[3]  = s31[3];
assign s30_g11[2]  = s31[2];
assign s30_g11[1]  = s31[1];
assign s30_g11[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s30_g12[31] = 1'b0;
assign s30_g12[30] = s31[30] ^ s31[31];
assign s30_g12[29] = s31[29] ^ s31[31];
assign s30_g12[28] = s31[28];
assign s30_g12[27] = s31[27] ^ s31[31];
assign s30_g12[26] = s31[26];
assign s30_g12[25] = s31[25] ^ s31[31];
assign s30_g12[24] = s31[24];
assign s30_g12[23] = s31[23] ^ s31[31];
assign s30_g12[22] = s31[22];
assign s30_g12[21] = s31[21];
assign s30_g12[20] = s31[20] ^ s31[31];
assign s30_g12[19] = s31[19];
assign s30_g12[18] = s31[18] ^ s31[31];
assign s30_g12[17] = s31[17] ^ s31[31];
assign s30_g12[16] = s31[16] ^ s31[31];
assign s30_g12[15] = s31[15] ^ s31[31];
assign s30_g12[14] = s31[14];
assign s30_g12[13] = s31[13];
assign s30_g12[12] = s31[12];
assign s30_g12[11] = s31[11];
assign s30_g12[10] = s31[10];
assign s30_g12[9]  = s31[9];
assign s30_g12[8]  = s31[8];
assign s30_g12[7]  = s31[7];
assign s30_g12[6]  = s31[6];
assign s30_g12[5]  = s31[5];
assign s30_g12[4]  = s31[4];
assign s30_g12[3]  = s31[3];
assign s30_g12[2]  = s31[2];
assign s30_g12[1]  = s31[1];
assign s30_g12[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s30_g13[31] = 1'b0;
assign s30_g13[30] = s31[30] ^ s31[31];
assign s30_g13[29] = s31[29];
assign s30_g13[28] = s31[28];
assign s30_g13[27] = s31[27] ^ s31[31];
assign s30_g13[26] = s31[26] ^ s31[31];
assign s30_g13[25] = s31[25] ^ s31[31];
assign s30_g13[24] = s31[24] ^ s31[31];
assign s30_g13[23] = s31[23] ^ s31[31];
assign s30_g13[22] = s31[22] ^ s31[31];
assign s30_g13[21] = s31[21];
assign s30_g13[20] = s31[20] ^ s31[31];
assign s30_g13[19] = s31[19] ^ s31[31];
assign s30_g13[18] = s31[18];
assign s30_g13[17] = s31[17] ^ s31[31];
assign s30_g13[16] = s31[16] ^ s31[31];
assign s30_g13[15] = s31[15] ^ s31[31];
assign s30_g13[14] = s31[14];
assign s30_g13[13] = s31[13];
assign s30_g13[12] = s31[12];
assign s30_g13[11] = s31[11];
assign s30_g13[10] = s31[10];
assign s30_g13[9]  = s31[9];
assign s30_g13[8]  = s31[8];
assign s30_g13[7]  = s31[7];
assign s30_g13[6]  = s31[6];
assign s30_g13[5]  = s31[5];
assign s30_g13[4]  = s31[4];
assign s30_g13[3]  = s31[3];
assign s30_g13[2]  = s31[2];
assign s30_g13[1]  = s31[1];
assign s30_g13[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s30_g14[31] = 1'b0;
assign s30_g14[30] = s31[30];
assign s30_g14[29] = s31[29] ^ s31[31];
assign s30_g14[28] = s31[28];
assign s30_g14[27] = s31[27];
assign s30_g14[26] = s31[26];
assign s30_g14[25] = s31[25] ^ s31[31];
assign s30_g14[24] = s31[24];
assign s30_g14[23] = s31[23];
assign s30_g14[22] = s31[22] ^ s31[31];
assign s30_g14[21] = s31[21] ^ s31[31];
assign s30_g14[20] = s31[20] ^ s31[31];
assign s30_g14[19] = s31[19];
assign s30_g14[18] = s31[18];
assign s30_g14[17] = s31[17];
assign s30_g14[16] = s31[16];
assign s30_g14[15] = s31[15] ^ s31[31];
assign s30_g14[14] = s31[14];
assign s30_g14[13] = s31[13];
assign s30_g14[12] = s31[12];
assign s30_g14[11] = s31[11];
assign s30_g14[10] = s31[10];
assign s30_g14[9]  = s31[9];
assign s30_g14[8]  = s31[8];
assign s30_g14[7]  = s31[7];
assign s30_g14[6]  = s31[6];
assign s30_g14[5]  = s31[5];
assign s30_g14[4]  = s31[4];
assign s30_g14[3]  = s31[3];
assign s30_g14[2]  = s31[2];
assign s30_g14[1]  = s31[1];
assign s30_g14[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s30_g15[31] = 1'b0;
assign s30_g15[30] = s31[30] ^ s31[31];
assign s30_g15[29] = s31[29] ^ s31[31];
assign s30_g15[28] = s31[28] ^ s31[31];
assign s30_g15[27] = s31[27] ^ s31[31];
assign s30_g15[26] = s31[26];
assign s30_g15[25] = s31[25];
assign s30_g15[24] = s31[24];
assign s30_g15[23] = s31[23];
assign s30_g15[22] = s31[22];
assign s30_g15[21] = s31[21] ^ s31[31];
assign s30_g15[20] = s31[20] ^ s31[31];
assign s30_g15[19] = s31[19];
assign s30_g15[18] = s31[18] ^ s31[31];
assign s30_g15[17] = s31[17];
assign s30_g15[16] = s31[16];
assign s30_g15[15] = s31[15] ^ s31[31];
assign s30_g15[14] = s31[14];
assign s30_g15[13] = s31[13];
assign s30_g15[12] = s31[12];
assign s30_g15[11] = s31[11];
assign s30_g15[10] = s31[10];
assign s30_g15[9]  = s31[9];
assign s30_g15[8]  = s31[8];
assign s30_g15[7]  = s31[7];
assign s30_g15[6]  = s31[6];
assign s30_g15[5]  = s31[5];
assign s30_g15[4]  = s31[4];
assign s30_g15[3]  = s31[3];
assign s30_g15[2]  = s31[2];
assign s30_g15[1]  = s31[1];
assign s30_g15[0]  = s31[0];

///////////////////////////////////////////////////////////////////////////
// Stage 31 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s30 =
    (poly_sel == 4'd0)  ? s30_g0  :
    (poly_sel == 4'd1)  ? s30_g1  :
    (poly_sel == 4'd2)  ? s30_g2  :
    (poly_sel == 4'd3)  ? s30_g3  :
    (poly_sel == 4'd4)  ? s30_g4  :
    (poly_sel == 4'd5)  ? s30_g5  :
    (poly_sel == 4'd6)  ? s30_g6  :
    (poly_sel == 4'd7)  ? s30_g7  :
    (poly_sel == 4'd8)  ? s30_g8  :
    (poly_sel == 4'd9)  ? s30_g9  :
    (poly_sel == 4'd10) ? s30_g10 :
    (poly_sel == 4'd11) ? s30_g11 :
    (poly_sel == 4'd12) ? s30_g12 :
    (poly_sel == 4'd13) ? s30_g13 :
    (poly_sel == 4'd14) ? s30_g14 :
                          s30_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 30 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s29_g0;
wire [31:0] s29_g1;
wire [31:0] s29_g2;
wire [31:0] s29_g3;
wire [31:0] s29_g4;
wire [31:0] s29_g5;
wire [31:0] s29_g6;
wire [31:0] s29_g7;
wire [31:0] s29_g8;
wire [31:0] s29_g9;
wire [31:0] s29_g10;
wire [31:0] s29_g11;
wire [31:0] s29_g12;
wire [31:0] s29_g13;
wire [31:0] s29_g14;
wire [31:0] s29_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s29_g0[31] = s30[31];
assign s29_g0[30] = 1'b0;
assign s29_g0[29] = s30[29];
assign s29_g0[28] = s30[28];
assign s29_g0[27] = s30[27] ^ s30[30];
assign s29_g0[26] = s30[26] ^ s30[30];
assign s29_g0[25] = s30[25];
assign s29_g0[24] = s30[24] ^ s30[30];
assign s29_g0[23] = s30[23];
assign s29_g0[22] = s30[22] ^ s30[30];
assign s29_g0[21] = s30[21] ^ s30[30];
assign s29_g0[20] = s30[20] ^ s30[30];
assign s29_g0[19] = s30[19];
assign s29_g0[18] = s30[18];
assign s29_g0[17] = s30[17] ^ s30[30];
assign s29_g0[16] = s30[16];
assign s29_g0[15] = s30[15];
assign s29_g0[14] = s30[14] ^ s30[30];
assign s29_g0[13] = s30[13];
assign s29_g0[12] = s30[12];
assign s29_g0[11] = s30[11];
assign s29_g0[10] = s30[10];
assign s29_g0[9]  = s30[9];
assign s29_g0[8]  = s30[8];
assign s29_g0[7]  = s30[7];
assign s29_g0[6]  = s30[6];
assign s29_g0[5]  = s30[5];
assign s29_g0[4]  = s30[4];
assign s29_g0[3]  = s30[3];
assign s29_g0[2]  = s30[2];
assign s29_g0[1]  = s30[1];
assign s29_g0[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s29_g1[31] = s30[31];
assign s29_g1[30] = 1'b0;
assign s29_g1[29] = s30[29] ^ s30[30];
assign s29_g1[28] = s30[28];
assign s29_g1[27] = s30[27];
assign s29_g1[26] = s30[26] ^ s30[30];
assign s29_g1[25] = s30[25];
assign s29_g1[24] = s30[24] ^ s30[30];
assign s29_g1[23] = s30[23];
assign s29_g1[22] = s30[22] ^ s30[30];
assign s29_g1[21] = s30[21];
assign s29_g1[20] = s30[20];
assign s29_g1[19] = s30[19] ^ s30[30];
assign s29_g1[18] = s30[18];
assign s29_g1[17] = s30[17] ^ s30[30];
assign s29_g1[16] = s30[16];
assign s29_g1[15] = s30[15] ^ s30[30];
assign s29_g1[14] = s30[14] ^ s30[30];
assign s29_g1[13] = s30[13];
assign s29_g1[12] = s30[12];
assign s29_g1[11] = s30[11];
assign s29_g1[10] = s30[10];
assign s29_g1[9]  = s30[9];
assign s29_g1[8]  = s30[8];
assign s29_g1[7]  = s30[7];
assign s29_g1[6]  = s30[6];
assign s29_g1[5]  = s30[5];
assign s29_g1[4]  = s30[4];
assign s29_g1[3]  = s30[3];
assign s29_g1[2]  = s30[2];
assign s29_g1[1]  = s30[1];
assign s29_g1[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s29_g2[31] = s30[31];
assign s29_g2[30] = 1'b0;
assign s29_g2[29] = s30[29] ^ s30[30];
assign s29_g2[28] = s30[28] ^ s30[30];
assign s29_g2[27] = s30[27];
assign s29_g2[26] = s30[26] ^ s30[30];
assign s29_g2[25] = s30[25];
assign s29_g2[24] = s30[24] ^ s30[30];
assign s29_g2[23] = s30[23];
assign s29_g2[22] = s30[22];
assign s29_g2[21] = s30[21] ^ s30[30];
assign s29_g2[20] = s30[20];
assign s29_g2[19] = s30[19] ^ s30[30];
assign s29_g2[18] = s30[18] ^ s30[30];
assign s29_g2[17] = s30[17];
assign s29_g2[16] = s30[16];
assign s29_g2[15] = s30[15];
assign s29_g2[14] = s30[14] ^ s30[30];
assign s29_g2[13] = s30[13];
assign s29_g2[12] = s30[12];
assign s29_g2[11] = s30[11];
assign s29_g2[10] = s30[10];
assign s29_g2[9]  = s30[9];
assign s29_g2[8]  = s30[8];
assign s29_g2[7]  = s30[7];
assign s29_g2[6]  = s30[6];
assign s29_g2[5]  = s30[5];
assign s29_g2[4]  = s30[4];
assign s29_g2[3]  = s30[3];
assign s29_g2[2]  = s30[2];
assign s29_g2[1]  = s30[1];
assign s29_g2[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s29_g3[31] = s30[31];
assign s29_g3[30] = 1'b0;
assign s29_g3[29] = s30[29];
assign s29_g3[28] = s30[28] ^ s30[30];
assign s29_g3[27] = s30[27];
assign s29_g3[26] = s30[26];
assign s29_g3[25] = s30[25] ^ s30[30];
assign s29_g3[24] = s30[24];
assign s29_g3[23] = s30[23] ^ s30[30];
assign s29_g3[22] = s30[22];
assign s29_g3[21] = s30[21] ^ s30[30];
assign s29_g3[20] = s30[20];
assign s29_g3[19] = s30[19] ^ s30[30];
assign s29_g3[18] = s30[18] ^ s30[30];
assign s29_g3[17] = s30[17];
assign s29_g3[16] = s30[16] ^ s30[30];
assign s29_g3[15] = s30[15];
assign s29_g3[14] = s30[14] ^ s30[30];
assign s29_g3[13] = s30[13];
assign s29_g3[12] = s30[12];
assign s29_g3[11] = s30[11];
assign s29_g3[10] = s30[10];
assign s29_g3[9]  = s30[9];
assign s29_g3[8]  = s30[8];
assign s29_g3[7]  = s30[7];
assign s29_g3[6]  = s30[6];
assign s29_g3[5]  = s30[5];
assign s29_g3[4]  = s30[4];
assign s29_g3[3]  = s30[3];
assign s29_g3[2]  = s30[2];
assign s29_g3[1]  = s30[1];
assign s29_g3[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s29_g4[31] = s30[31];
assign s29_g4[30] = 1'b0;
assign s29_g4[29] = s30[29] ^ s30[30];
assign s29_g4[28] = s30[28];
assign s29_g4[27] = s30[27] ^ s30[30];
assign s29_g4[26] = s30[26];
assign s29_g4[25] = s30[25];
assign s29_g4[24] = s30[24];
assign s29_g4[23] = s30[23] ^ s30[30];
assign s29_g4[22] = s30[22];
assign s29_g4[21] = s30[21] ^ s30[30];
assign s29_g4[20] = s30[20];
assign s29_g4[19] = s30[19];
assign s29_g4[18] = s30[18] ^ s30[30];
assign s29_g4[17] = s30[17];
assign s29_g4[16] = s30[16];
assign s29_g4[15] = s30[15];
assign s29_g4[14] = s30[14] ^ s30[30];
assign s29_g4[13] = s30[13];
assign s29_g4[12] = s30[12];
assign s29_g4[11] = s30[11];
assign s29_g4[10] = s30[10];
assign s29_g4[9]  = s30[9];
assign s29_g4[8]  = s30[8];
assign s29_g4[7]  = s30[7];
assign s29_g4[6]  = s30[6];
assign s29_g4[5]  = s30[5];
assign s29_g4[4]  = s30[4];
assign s29_g4[3]  = s30[3];
assign s29_g4[2]  = s30[2];
assign s29_g4[1]  = s30[1];
assign s29_g4[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s29_g5[31] = s30[31];
assign s29_g5[30] = 1'b0;
assign s29_g5[29] = s30[29];
assign s29_g5[28] = s30[28] ^ s30[30];
assign s29_g5[27] = s30[27] ^ s30[30];
assign s29_g5[26] = s30[26] ^ s30[30];
assign s29_g5[25] = s30[25] ^ s30[30];
assign s29_g5[24] = s30[24] ^ s30[30];
assign s29_g5[23] = s30[23] ^ s30[30];
assign s29_g5[22] = s30[22];
assign s29_g5[21] = s30[21] ^ s30[30];
assign s29_g5[20] = s30[20] ^ s30[30];
assign s29_g5[19] = s30[19] ^ s30[30];
assign s29_g5[18] = s30[18];
assign s29_g5[17] = s30[17] ^ s30[30];
assign s29_g5[16] = s30[16] ^ s30[30];
assign s29_g5[15] = s30[15];
assign s29_g5[14] = s30[14] ^ s30[30];
assign s29_g5[13] = s30[13];
assign s29_g5[12] = s30[12];
assign s29_g5[11] = s30[11];
assign s29_g5[10] = s30[10];
assign s29_g5[9]  = s30[9];
assign s29_g5[8]  = s30[8];
assign s29_g5[7]  = s30[7];
assign s29_g5[6]  = s30[6];
assign s29_g5[5]  = s30[5];
assign s29_g5[4]  = s30[4];
assign s29_g5[3]  = s30[3];
assign s29_g5[2]  = s30[2];
assign s29_g5[1]  = s30[1];
assign s29_g5[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s29_g6[31] = s30[31];
assign s29_g6[30] = 1'b0;
assign s29_g6[29] = s30[29] ^ s30[30];
assign s29_g6[28] = s30[28];
assign s29_g6[27] = s30[27] ^ s30[30];
assign s29_g6[26] = s30[26];
assign s29_g6[25] = s30[25];
assign s29_g6[24] = s30[24];
assign s29_g6[23] = s30[23] ^ s30[30];
assign s29_g6[22] = s30[22] ^ s30[30];
assign s29_g6[21] = s30[21];
assign s29_g6[20] = s30[20];
assign s29_g6[19] = s30[19];
assign s29_g6[18] = s30[18] ^ s30[30];
assign s29_g6[17] = s30[17] ^ s30[30];
assign s29_g6[16] = s30[16];
assign s29_g6[15] = s30[15] ^ s30[30];
assign s29_g6[14] = s30[14] ^ s30[30];
assign s29_g6[13] = s30[13];
assign s29_g6[12] = s30[12];
assign s29_g6[11] = s30[11];
assign s29_g6[10] = s30[10];
assign s29_g6[9]  = s30[9];
assign s29_g6[8]  = s30[8];
assign s29_g6[7]  = s30[7];
assign s29_g6[6]  = s30[6];
assign s29_g6[5]  = s30[5];
assign s29_g6[4]  = s30[4];
assign s29_g6[3]  = s30[3];
assign s29_g6[2]  = s30[2];
assign s29_g6[1]  = s30[1];
assign s29_g6[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s29_g7[31] = s30[31];
assign s29_g7[30] = 1'b0;
assign s29_g7[29] = s30[29];
assign s29_g7[28] = s30[28] ^ s30[30];
assign s29_g7[27] = s30[27] ^ s30[30];
assign s29_g7[26] = s30[26] ^ s30[30];
assign s29_g7[25] = s30[25] ^ s30[30];
assign s29_g7[24] = s30[24] ^ s30[30];
assign s29_g7[23] = s30[23];
assign s29_g7[22] = s30[22];
assign s29_g7[21] = s30[21] ^ s30[30];
assign s29_g7[20] = s30[20];
assign s29_g7[19] = s30[19] ^ s30[30];
assign s29_g7[18] = s30[18];
assign s29_g7[17] = s30[17];
assign s29_g7[16] = s30[16];
assign s29_g7[15] = s30[15];
assign s29_g7[14] = s30[14] ^ s30[30];
assign s29_g7[13] = s30[13];
assign s29_g7[12] = s30[12];
assign s29_g7[11] = s30[11];
assign s29_g7[10] = s30[10];
assign s29_g7[9]  = s30[9];
assign s29_g7[8]  = s30[8];
assign s29_g7[7]  = s30[7];
assign s29_g7[6]  = s30[6];
assign s29_g7[5]  = s30[5];
assign s29_g7[4]  = s30[4];
assign s29_g7[3]  = s30[3];
assign s29_g7[2]  = s30[2];
assign s29_g7[1]  = s30[1];
assign s29_g7[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s29_g8[31] = s30[31];
assign s29_g8[30] = 1'b0;
assign s29_g8[29] = s30[29] ^ s30[30];
assign s29_g8[28] = s30[28] ^ s30[30];
assign s29_g8[27] = s30[27];
assign s29_g8[26] = s30[26];
assign s29_g8[25] = s30[25];
assign s29_g8[24] = s30[24] ^ s30[30];
assign s29_g8[23] = s30[23];
assign s29_g8[22] = s30[22] ^ s30[30];
assign s29_g8[21] = s30[21];
assign s29_g8[20] = s30[20] ^ s30[30];
assign s29_g8[19] = s30[19];
assign s29_g8[18] = s30[18] ^ s30[30];
assign s29_g8[17] = s30[17];
assign s29_g8[16] = s30[16];
assign s29_g8[15] = s30[15] ^ s30[30];
assign s29_g8[14] = s30[14] ^ s30[30];
assign s29_g8[13] = s30[13];
assign s29_g8[12] = s30[12];
assign s29_g8[11] = s30[11];
assign s29_g8[10] = s30[10];
assign s29_g8[9]  = s30[9];
assign s29_g8[8]  = s30[8];
assign s29_g8[7]  = s30[7];
assign s29_g8[6]  = s30[6];
assign s29_g8[5]  = s30[5];
assign s29_g8[4]  = s30[4];
assign s29_g8[3]  = s30[3];
assign s29_g8[2]  = s30[2];
assign s29_g8[1]  = s30[1];
assign s29_g8[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s29_g9[31] = s30[31];
assign s29_g9[30] = 1'b0;
assign s29_g9[29] = s30[29];
assign s29_g9[28] = s30[28] ^ s30[30];
assign s29_g9[27] = s30[27] ^ s30[30];
assign s29_g9[26] = s30[26] ^ s30[30];
assign s29_g9[25] = s30[25] ^ s30[30];
assign s29_g9[24] = s30[24] ^ s30[30];
assign s29_g9[23] = s30[23];
assign s29_g9[22] = s30[22] ^ s30[30];
assign s29_g9[21] = s30[21] ^ s30[30];
assign s29_g9[20] = s30[20] ^ s30[30];
assign s29_g9[19] = s30[19];
assign s29_g9[18] = s30[18];
assign s29_g9[17] = s30[17];
assign s29_g9[16] = s30[16] ^ s30[30];
assign s29_g9[15] = s30[15];
assign s29_g9[14] = s30[14] ^ s30[30];
assign s29_g9[13] = s30[13];
assign s29_g9[12] = s30[12];
assign s29_g9[11] = s30[11];
assign s29_g9[10] = s30[10];
assign s29_g9[9]  = s30[9];
assign s29_g9[8]  = s30[8];
assign s29_g9[7]  = s30[7];
assign s29_g9[6]  = s30[6];
assign s29_g9[5]  = s30[5];
assign s29_g9[4]  = s30[4];
assign s29_g9[3]  = s30[3];
assign s29_g9[2]  = s30[2];
assign s29_g9[1]  = s30[1];
assign s29_g9[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s29_g10[31] = s30[31];
assign s29_g10[30] = 1'b0;
assign s29_g10[29] = s30[29];
assign s29_g10[28] = s30[28];
assign s29_g10[27] = s30[27];
assign s29_g10[26] = s30[26];
assign s29_g10[25] = s30[25] ^ s30[30];
assign s29_g10[24] = s30[24] ^ s30[30];
assign s29_g10[23] = s30[23];
assign s29_g10[22] = s30[22] ^ s30[30];
assign s29_g10[21] = s30[21] ^ s30[30];
assign s29_g10[20] = s30[20];
assign s29_g10[19] = s30[19];
assign s29_g10[18] = s30[18];
assign s29_g10[17] = s30[17];
assign s29_g10[16] = s30[16];
assign s29_g10[15] = s30[15] ^ s30[30];
assign s29_g10[14] = s30[14] ^ s30[30];
assign s29_g10[13] = s30[13];
assign s29_g10[12] = s30[12];
assign s29_g10[11] = s30[11];
assign s29_g10[10] = s30[10];
assign s29_g10[9]  = s30[9];
assign s29_g10[8]  = s30[8];
assign s29_g10[7]  = s30[7];
assign s29_g10[6]  = s30[6];
assign s29_g10[5]  = s30[5];
assign s29_g10[4]  = s30[4];
assign s29_g10[3]  = s30[3];
assign s29_g10[2]  = s30[2];
assign s29_g10[1]  = s30[1];
assign s29_g10[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s29_g11[31] = s30[31];
assign s29_g11[30] = 1'b0;
assign s29_g11[29] = s30[29] ^ s30[30];
assign s29_g11[28] = s30[28];
assign s29_g11[27] = s30[27] ^ s30[30];
assign s29_g11[26] = s30[26] ^ s30[30];
assign s29_g11[25] = s30[25];
assign s29_g11[24] = s30[24];
assign s29_g11[23] = s30[23] ^ s30[30];
assign s29_g11[22] = s30[22];
assign s29_g11[21] = s30[21] ^ s30[30];
assign s29_g11[20] = s30[20] ^ s30[30];
assign s29_g11[19] = s30[19] ^ s30[30];
assign s29_g11[18] = s30[18];
assign s29_g11[17] = s30[17] ^ s30[30];
assign s29_g11[16] = s30[16];
assign s29_g11[15] = s30[15] ^ s30[30];
assign s29_g11[14] = s30[14] ^ s30[30];
assign s29_g11[13] = s30[13];
assign s29_g11[12] = s30[12];
assign s29_g11[11] = s30[11];
assign s29_g11[10] = s30[10];
assign s29_g11[9]  = s30[9];
assign s29_g11[8]  = s30[8];
assign s29_g11[7]  = s30[7];
assign s29_g11[6]  = s30[6];
assign s29_g11[5]  = s30[5];
assign s29_g11[4]  = s30[4];
assign s29_g11[3]  = s30[3];
assign s29_g11[2]  = s30[2];
assign s29_g11[1]  = s30[1];
assign s29_g11[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s29_g12[31] = s30[31];
assign s29_g12[30] = 1'b0;
assign s29_g12[29] = s30[29] ^ s30[30];
assign s29_g12[28] = s30[28] ^ s30[30];
assign s29_g12[27] = s30[27];
assign s29_g12[26] = s30[26] ^ s30[30];
assign s29_g12[25] = s30[25];
assign s29_g12[24] = s30[24] ^ s30[30];
assign s29_g12[23] = s30[23];
assign s29_g12[22] = s30[22] ^ s30[30];
assign s29_g12[21] = s30[21];
assign s29_g12[20] = s30[20];
assign s29_g12[19] = s30[19] ^ s30[30];
assign s29_g12[18] = s30[18];
assign s29_g12[17] = s30[17] ^ s30[30];
assign s29_g12[16] = s30[16] ^ s30[30];
assign s29_g12[15] = s30[15] ^ s30[30];
assign s29_g12[14] = s30[14] ^ s30[30];
assign s29_g12[13] = s30[13];
assign s29_g12[12] = s30[12];
assign s29_g12[11] = s30[11];
assign s29_g12[10] = s30[10];
assign s29_g12[9]  = s30[9];
assign s29_g12[8]  = s30[8];
assign s29_g12[7]  = s30[7];
assign s29_g12[6]  = s30[6];
assign s29_g12[5]  = s30[5];
assign s29_g12[4]  = s30[4];
assign s29_g12[3]  = s30[3];
assign s29_g12[2]  = s30[2];
assign s29_g12[1]  = s30[1];
assign s29_g12[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s29_g13[31] = s30[31];
assign s29_g13[30] = 1'b0;
assign s29_g13[29] = s30[29] ^ s30[30];
assign s29_g13[28] = s30[28];
assign s29_g13[27] = s30[27];
assign s29_g13[26] = s30[26] ^ s30[30];
assign s29_g13[25] = s30[25] ^ s30[30];
assign s29_g13[24] = s30[24] ^ s30[30];
assign s29_g13[23] = s30[23] ^ s30[30];
assign s29_g13[22] = s30[22] ^ s30[30];
assign s29_g13[21] = s30[21] ^ s30[30];
assign s29_g13[20] = s30[20];
assign s29_g13[19] = s30[19] ^ s30[30];
assign s29_g13[18] = s30[18] ^ s30[30];
assign s29_g13[17] = s30[17];
assign s29_g13[16] = s30[16] ^ s30[30];
assign s29_g13[15] = s30[15] ^ s30[30];
assign s29_g13[14] = s30[14] ^ s30[30];
assign s29_g13[13] = s30[13];
assign s29_g13[12] = s30[12];
assign s29_g13[11] = s30[11];
assign s29_g13[10] = s30[10];
assign s29_g13[9]  = s30[9];
assign s29_g13[8]  = s30[8];
assign s29_g13[7]  = s30[7];
assign s29_g13[6]  = s30[6];
assign s29_g13[5]  = s30[5];
assign s29_g13[4]  = s30[4];
assign s29_g13[3]  = s30[3];
assign s29_g13[2]  = s30[2];
assign s29_g13[1]  = s30[1];
assign s29_g13[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s29_g14[31] = s30[31];
assign s29_g14[30] = 1'b0;
assign s29_g14[29] = s30[29];
assign s29_g14[28] = s30[28] ^ s30[30];
assign s29_g14[27] = s30[27];
assign s29_g14[26] = s30[26];
assign s29_g14[25] = s30[25];
assign s29_g14[24] = s30[24] ^ s30[30];
assign s29_g14[23] = s30[23];
assign s29_g14[22] = s30[22];
assign s29_g14[21] = s30[21] ^ s30[30];
assign s29_g14[20] = s30[20] ^ s30[30];
assign s29_g14[19] = s30[19] ^ s30[30];
assign s29_g14[18] = s30[18];
assign s29_g14[17] = s30[17];
assign s29_g14[16] = s30[16];
assign s29_g14[15] = s30[15];
assign s29_g14[14] = s30[14] ^ s30[30];
assign s29_g14[13] = s30[13];
assign s29_g14[12] = s30[12];
assign s29_g14[11] = s30[11];
assign s29_g14[10] = s30[10];
assign s29_g14[9]  = s30[9];
assign s29_g14[8]  = s30[8];
assign s29_g14[7]  = s30[7];
assign s29_g14[6]  = s30[6];
assign s29_g14[5]  = s30[5];
assign s29_g14[4]  = s30[4];
assign s29_g14[3]  = s30[3];
assign s29_g14[2]  = s30[2];
assign s29_g14[1]  = s30[1];
assign s29_g14[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s29_g15[31] = s30[31];
assign s29_g15[30] = 1'b0;
assign s29_g15[29] = s30[29] ^ s30[30];
assign s29_g15[28] = s30[28] ^ s30[30];
assign s29_g15[27] = s30[27] ^ s30[30];
assign s29_g15[26] = s30[26] ^ s30[30];
assign s29_g15[25] = s30[25];
assign s29_g15[24] = s30[24];
assign s29_g15[23] = s30[23];
assign s29_g15[22] = s30[22];
assign s29_g15[21] = s30[21];
assign s29_g15[20] = s30[20] ^ s30[30];
assign s29_g15[19] = s30[19] ^ s30[30];
assign s29_g15[18] = s30[18];
assign s29_g15[17] = s30[17] ^ s30[30];
assign s29_g15[16] = s30[16];
assign s29_g15[15] = s30[15];
assign s29_g15[14] = s30[14] ^ s30[30];
assign s29_g15[13] = s30[13];
assign s29_g15[12] = s30[12];
assign s29_g15[11] = s30[11];
assign s29_g15[10] = s30[10];
assign s29_g15[9]  = s30[9];
assign s29_g15[8]  = s30[8];
assign s29_g15[7]  = s30[7];
assign s29_g15[6]  = s30[6];
assign s29_g15[5]  = s30[5];
assign s29_g15[4]  = s30[4];
assign s29_g15[3]  = s30[3];
assign s29_g15[2]  = s30[2];
assign s29_g15[1]  = s30[1];
assign s29_g15[0]  = s30[0];

///////////////////////////////////////////////////////////////////////////
// Stage 30 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s29 =
    (poly_sel == 4'd0)  ? s29_g0  :
    (poly_sel == 4'd1)  ? s29_g1  :
    (poly_sel == 4'd2)  ? s29_g2  :
    (poly_sel == 4'd3)  ? s29_g3  :
    (poly_sel == 4'd4)  ? s29_g4  :
    (poly_sel == 4'd5)  ? s29_g5  :
    (poly_sel == 4'd6)  ? s29_g6  :
    (poly_sel == 4'd7)  ? s29_g7  :
    (poly_sel == 4'd8)  ? s29_g8  :
    (poly_sel == 4'd9)  ? s29_g9  :
    (poly_sel == 4'd10) ? s29_g10 :
    (poly_sel == 4'd11) ? s29_g11 :
    (poly_sel == 4'd12) ? s29_g12 :
    (poly_sel == 4'd13) ? s29_g13 :
    (poly_sel == 4'd14) ? s29_g14 :
                          s29_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 29 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s28_g0;
wire [31:0] s28_g1;
wire [31:0] s28_g2;
wire [31:0] s28_g3;
wire [31:0] s28_g4;
wire [31:0] s28_g5;
wire [31:0] s28_g6;
wire [31:0] s28_g7;
wire [31:0] s28_g8;
wire [31:0] s28_g9;
wire [31:0] s28_g10;
wire [31:0] s28_g11;
wire [31:0] s28_g12;
wire [31:0] s28_g13;
wire [31:0] s28_g14;
wire [31:0] s28_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s28_g0[31] = s29[31];
assign s28_g0[30] = s29[30];
assign s28_g0[29] = 1'b0;
assign s28_g0[28] = s29[28];
assign s28_g0[27] = s29[27];
assign s28_g0[26] = s29[26] ^ s29[29];
assign s28_g0[25] = s29[25] ^ s29[29];
assign s28_g0[24] = s29[24];
assign s28_g0[23] = s29[23] ^ s29[29];
assign s28_g0[22] = s29[22];
assign s28_g0[21] = s29[21] ^ s29[29];
assign s28_g0[20] = s29[20] ^ s29[29];
assign s28_g0[19] = s29[19] ^ s29[29];
assign s28_g0[18] = s29[18];
assign s28_g0[17] = s29[17];
assign s28_g0[16] = s29[16] ^ s29[29];
assign s28_g0[15] = s29[15];
assign s28_g0[14] = s29[14];
assign s28_g0[13] = s29[13] ^ s29[29];
assign s28_g0[12] = s29[12];
assign s28_g0[11] = s29[11];
assign s28_g0[10] = s29[10];
assign s28_g0[9]  = s29[9];
assign s28_g0[8]  = s29[8];
assign s28_g0[7]  = s29[7];
assign s28_g0[6]  = s29[6];
assign s28_g0[5]  = s29[5];
assign s28_g0[4]  = s29[4];
assign s28_g0[3]  = s29[3];
assign s28_g0[2]  = s29[2];
assign s28_g0[1]  = s29[1];
assign s28_g0[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s28_g1[31] = s29[31];
assign s28_g1[30] = s29[30];
assign s28_g1[29] = 1'b0;
assign s28_g1[28] = s29[28] ^ s29[29];
assign s28_g1[27] = s29[27];
assign s28_g1[26] = s29[26];
assign s28_g1[25] = s29[25] ^ s29[29];
assign s28_g1[24] = s29[24];
assign s28_g1[23] = s29[23] ^ s29[29];
assign s28_g1[22] = s29[22];
assign s28_g1[21] = s29[21] ^ s29[29];
assign s28_g1[20] = s29[20];
assign s28_g1[19] = s29[19];
assign s28_g1[18] = s29[18] ^ s29[29];
assign s28_g1[17] = s29[17];
assign s28_g1[16] = s29[16] ^ s29[29];
assign s28_g1[15] = s29[15];
assign s28_g1[14] = s29[14] ^ s29[29];
assign s28_g1[13] = s29[13] ^ s29[29];
assign s28_g1[12] = s29[12];
assign s28_g1[11] = s29[11];
assign s28_g1[10] = s29[10];
assign s28_g1[9]  = s29[9];
assign s28_g1[8]  = s29[8];
assign s28_g1[7]  = s29[7];
assign s28_g1[6]  = s29[6];
assign s28_g1[5]  = s29[5];
assign s28_g1[4]  = s29[4];
assign s28_g1[3]  = s29[3];
assign s28_g1[2]  = s29[2];
assign s28_g1[1]  = s29[1];
assign s28_g1[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s28_g2[31] = s29[31];
assign s28_g2[30] = s29[30];
assign s28_g2[29] = 1'b0;
assign s28_g2[28] = s29[28] ^ s29[29];
assign s28_g2[27] = s29[27] ^ s29[29];
assign s28_g2[26] = s29[26];
assign s28_g2[25] = s29[25] ^ s29[29];
assign s28_g2[24] = s29[24];
assign s28_g2[23] = s29[23] ^ s29[29];
assign s28_g2[22] = s29[22];
assign s28_g2[21] = s29[21];
assign s28_g2[20] = s29[20] ^ s29[29];
assign s28_g2[19] = s29[19];
assign s28_g2[18] = s29[18] ^ s29[29];
assign s28_g2[17] = s29[17] ^ s29[29];
assign s28_g2[16] = s29[16];
assign s28_g2[15] = s29[15];
assign s28_g2[14] = s29[14];
assign s28_g2[13] = s29[13] ^ s29[29];
assign s28_g2[12] = s29[12];
assign s28_g2[11] = s29[11];
assign s28_g2[10] = s29[10];
assign s28_g2[9]  = s29[9];
assign s28_g2[8]  = s29[8];
assign s28_g2[7]  = s29[7];
assign s28_g2[6]  = s29[6];
assign s28_g2[5]  = s29[5];
assign s28_g2[4]  = s29[4];
assign s28_g2[3]  = s29[3];
assign s28_g2[2]  = s29[2];
assign s28_g2[1]  = s29[1];
assign s28_g2[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s28_g3[31] = s29[31];
assign s28_g3[30] = s29[30];
assign s28_g3[29] = 1'b0;
assign s28_g3[28] = s29[28];
assign s28_g3[27] = s29[27] ^ s29[29];
assign s28_g3[26] = s29[26];
assign s28_g3[25] = s29[25];
assign s28_g3[24] = s29[24] ^ s29[29];
assign s28_g3[23] = s29[23];
assign s28_g3[22] = s29[22] ^ s29[29];
assign s28_g3[21] = s29[21];
assign s28_g3[20] = s29[20] ^ s29[29];
assign s28_g3[19] = s29[19];
assign s28_g3[18] = s29[18] ^ s29[29];
assign s28_g3[17] = s29[17] ^ s29[29];
assign s28_g3[16] = s29[16];
assign s28_g3[15] = s29[15] ^ s29[29];
assign s28_g3[14] = s29[14];
assign s28_g3[13] = s29[13] ^ s29[29];
assign s28_g3[12] = s29[12];
assign s28_g3[11] = s29[11];
assign s28_g3[10] = s29[10];
assign s28_g3[9]  = s29[9];
assign s28_g3[8]  = s29[8];
assign s28_g3[7]  = s29[7];
assign s28_g3[6]  = s29[6];
assign s28_g3[5]  = s29[5];
assign s28_g3[4]  = s29[4];
assign s28_g3[3]  = s29[3];
assign s28_g3[2]  = s29[2];
assign s28_g3[1]  = s29[1];
assign s28_g3[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s28_g4[31] = s29[31];
assign s28_g4[30] = s29[30];
assign s28_g4[29] = 1'b0;
assign s28_g4[28] = s29[28] ^ s29[29];
assign s28_g4[27] = s29[27];
assign s28_g4[26] = s29[26] ^ s29[29];
assign s28_g4[25] = s29[25];
assign s28_g4[24] = s29[24];
assign s28_g4[23] = s29[23];
assign s28_g4[22] = s29[22] ^ s29[29];
assign s28_g4[21] = s29[21];
assign s28_g4[20] = s29[20] ^ s29[29];
assign s28_g4[19] = s29[19];
assign s28_g4[18] = s29[18];
assign s28_g4[17] = s29[17] ^ s29[29];
assign s28_g4[16] = s29[16];
assign s28_g4[15] = s29[15];
assign s28_g4[14] = s29[14];
assign s28_g4[13] = s29[13] ^ s29[29];
assign s28_g4[12] = s29[12];
assign s28_g4[11] = s29[11];
assign s28_g4[10] = s29[10];
assign s28_g4[9]  = s29[9];
assign s28_g4[8]  = s29[8];
assign s28_g4[7]  = s29[7];
assign s28_g4[6]  = s29[6];
assign s28_g4[5]  = s29[5];
assign s28_g4[4]  = s29[4];
assign s28_g4[3]  = s29[3];
assign s28_g4[2]  = s29[2];
assign s28_g4[1]  = s29[1];
assign s28_g4[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s28_g5[31] = s29[31];
assign s28_g5[30] = s29[30];
assign s28_g5[29] = 1'b0;
assign s28_g5[28] = s29[28];
assign s28_g5[27] = s29[27] ^ s29[29];
assign s28_g5[26] = s29[26] ^ s29[29];
assign s28_g5[25] = s29[25] ^ s29[29];
assign s28_g5[24] = s29[24] ^ s29[29];
assign s28_g5[23] = s29[23] ^ s29[29];
assign s28_g5[22] = s29[22] ^ s29[29];
assign s28_g5[21] = s29[21];
assign s28_g5[20] = s29[20] ^ s29[29];
assign s28_g5[19] = s29[19] ^ s29[29];
assign s28_g5[18] = s29[18] ^ s29[29];
assign s28_g5[17] = s29[17];
assign s28_g5[16] = s29[16] ^ s29[29];
assign s28_g5[15] = s29[15] ^ s29[29];
assign s28_g5[14] = s29[14];
assign s28_g5[13] = s29[13] ^ s29[29];
assign s28_g5[12] = s29[12];
assign s28_g5[11] = s29[11];
assign s28_g5[10] = s29[10];
assign s28_g5[9]  = s29[9];
assign s28_g5[8]  = s29[8];
assign s28_g5[7]  = s29[7];
assign s28_g5[6]  = s29[6];
assign s28_g5[5]  = s29[5];
assign s28_g5[4]  = s29[4];
assign s28_g5[3]  = s29[3];
assign s28_g5[2]  = s29[2];
assign s28_g5[1]  = s29[1];
assign s28_g5[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s28_g6[31] = s29[31];
assign s28_g6[30] = s29[30];
assign s28_g6[29] = 1'b0;
assign s28_g6[28] = s29[28] ^ s29[29];
assign s28_g6[27] = s29[27];
assign s28_g6[26] = s29[26] ^ s29[29];
assign s28_g6[25] = s29[25];
assign s28_g6[24] = s29[24];
assign s28_g6[23] = s29[23];
assign s28_g6[22] = s29[22] ^ s29[29];
assign s28_g6[21] = s29[21] ^ s29[29];
assign s28_g6[20] = s29[20];
assign s28_g6[19] = s29[19];
assign s28_g6[18] = s29[18];
assign s28_g6[17] = s29[17] ^ s29[29];
assign s28_g6[16] = s29[16] ^ s29[29];
assign s28_g6[15] = s29[15];
assign s28_g6[14] = s29[14] ^ s29[29];
assign s28_g6[13] = s29[13] ^ s29[29];
assign s28_g6[12] = s29[12];
assign s28_g6[11] = s29[11];
assign s28_g6[10] = s29[10];
assign s28_g6[9]  = s29[9];
assign s28_g6[8]  = s29[8];
assign s28_g6[7]  = s29[7];
assign s28_g6[6]  = s29[6];
assign s28_g6[5]  = s29[5];
assign s28_g6[4]  = s29[4];
assign s28_g6[3]  = s29[3];
assign s28_g6[2]  = s29[2];
assign s28_g6[1]  = s29[1];
assign s28_g6[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s28_g7[31] = s29[31];
assign s28_g7[30] = s29[30];
assign s28_g7[29] = 1'b0;
assign s28_g7[28] = s29[28];
assign s28_g7[27] = s29[27] ^ s29[29];
assign s28_g7[26] = s29[26] ^ s29[29];
assign s28_g7[25] = s29[25] ^ s29[29];
assign s28_g7[24] = s29[24] ^ s29[29];
assign s28_g7[23] = s29[23] ^ s29[29];
assign s28_g7[22] = s29[22];
assign s28_g7[21] = s29[21];
assign s28_g7[20] = s29[20] ^ s29[29];
assign s28_g7[19] = s29[19];
assign s28_g7[18] = s29[18] ^ s29[29];
assign s28_g7[17] = s29[17];
assign s28_g7[16] = s29[16];
assign s28_g7[15] = s29[15];
assign s28_g7[14] = s29[14];
assign s28_g7[13] = s29[13] ^ s29[29];
assign s28_g7[12] = s29[12];
assign s28_g7[11] = s29[11];
assign s28_g7[10] = s29[10];
assign s28_g7[9]  = s29[9];
assign s28_g7[8]  = s29[8];
assign s28_g7[7]  = s29[7];
assign s28_g7[6]  = s29[6];
assign s28_g7[5]  = s29[5];
assign s28_g7[4]  = s29[4];
assign s28_g7[3]  = s29[3];
assign s28_g7[2]  = s29[2];
assign s28_g7[1]  = s29[1];
assign s28_g7[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s28_g8[31] = s29[31];
assign s28_g8[30] = s29[30];
assign s28_g8[29] = 1'b0;
assign s28_g8[28] = s29[28] ^ s29[29];
assign s28_g8[27] = s29[27] ^ s29[29];
assign s28_g8[26] = s29[26];
assign s28_g8[25] = s29[25];
assign s28_g8[24] = s29[24];
assign s28_g8[23] = s29[23] ^ s29[29];
assign s28_g8[22] = s29[22];
assign s28_g8[21] = s29[21] ^ s29[29];
assign s28_g8[20] = s29[20];
assign s28_g8[19] = s29[19] ^ s29[29];
assign s28_g8[18] = s29[18];
assign s28_g8[17] = s29[17] ^ s29[29];
assign s28_g8[16] = s29[16];
assign s28_g8[15] = s29[15];
assign s28_g8[14] = s29[14] ^ s29[29];
assign s28_g8[13] = s29[13] ^ s29[29];
assign s28_g8[12] = s29[12];
assign s28_g8[11] = s29[11];
assign s28_g8[10] = s29[10];
assign s28_g8[9]  = s29[9];
assign s28_g8[8]  = s29[8];
assign s28_g8[7]  = s29[7];
assign s28_g8[6]  = s29[6];
assign s28_g8[5]  = s29[5];
assign s28_g8[4]  = s29[4];
assign s28_g8[3]  = s29[3];
assign s28_g8[2]  = s29[2];
assign s28_g8[1]  = s29[1];
assign s28_g8[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s28_g9[31] = s29[31];
assign s28_g9[30] = s29[30];
assign s28_g9[29] = 1'b0;
assign s28_g9[28] = s29[28];
assign s28_g9[27] = s29[27] ^ s29[29];
assign s28_g9[26] = s29[26] ^ s29[29];
assign s28_g9[25] = s29[25] ^ s29[29];
assign s28_g9[24] = s29[24] ^ s29[29];
assign s28_g9[23] = s29[23] ^ s29[29];
assign s28_g9[22] = s29[22];
assign s28_g9[21] = s29[21] ^ s29[29];
assign s28_g9[20] = s29[20] ^ s29[29];
assign s28_g9[19] = s29[19] ^ s29[29];
assign s28_g9[18] = s29[18];
assign s28_g9[17] = s29[17];
assign s28_g9[16] = s29[16];
assign s28_g9[15] = s29[15] ^ s29[29];
assign s28_g9[14] = s29[14];
assign s28_g9[13] = s29[13] ^ s29[29];
assign s28_g9[12] = s29[12];
assign s28_g9[11] = s29[11];
assign s28_g9[10] = s29[10];
assign s28_g9[9]  = s29[9];
assign s28_g9[8]  = s29[8];
assign s28_g9[7]  = s29[7];
assign s28_g9[6]  = s29[6];
assign s28_g9[5]  = s29[5];
assign s28_g9[4]  = s29[4];
assign s28_g9[3]  = s29[3];
assign s28_g9[2]  = s29[2];
assign s28_g9[1]  = s29[1];
assign s28_g9[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s28_g10[31] = s29[31];
assign s28_g10[30] = s29[30];
assign s28_g10[29] = 1'b0;
assign s28_g10[28] = s29[28];
assign s28_g10[27] = s29[27];
assign s28_g10[26] = s29[26];
assign s28_g10[25] = s29[25];
assign s28_g10[24] = s29[24] ^ s29[29];
assign s28_g10[23] = s29[23] ^ s29[29];
assign s28_g10[22] = s29[22];
assign s28_g10[21] = s29[21] ^ s29[29];
assign s28_g10[20] = s29[20] ^ s29[29];
assign s28_g10[19] = s29[19];
assign s28_g10[18] = s29[18];
assign s28_g10[17] = s29[17];
assign s28_g10[16] = s29[16];
assign s28_g10[15] = s29[15];
assign s28_g10[14] = s29[14] ^ s29[29];
assign s28_g10[13] = s29[13] ^ s29[29];
assign s28_g10[12] = s29[12];
assign s28_g10[11] = s29[11];
assign s28_g10[10] = s29[10];
assign s28_g10[9]  = s29[9];
assign s28_g10[8]  = s29[8];
assign s28_g10[7]  = s29[7];
assign s28_g10[6]  = s29[6];
assign s28_g10[5]  = s29[5];
assign s28_g10[4]  = s29[4];
assign s28_g10[3]  = s29[3];
assign s28_g10[2]  = s29[2];
assign s28_g10[1]  = s29[1];
assign s28_g10[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s28_g11[31] = s29[31];
assign s28_g11[30] = s29[30];
assign s28_g11[29] = 1'b0;
assign s28_g11[28] = s29[28] ^ s29[29];
assign s28_g11[27] = s29[27];
assign s28_g11[26] = s29[26] ^ s29[29];
assign s28_g11[25] = s29[25] ^ s29[29];
assign s28_g11[24] = s29[24];
assign s28_g11[23] = s29[23];
assign s28_g11[22] = s29[22] ^ s29[29];
assign s28_g11[21] = s29[21];
assign s28_g11[20] = s29[20] ^ s29[29];
assign s28_g11[19] = s29[19] ^ s29[29];
assign s28_g11[18] = s29[18] ^ s29[29];
assign s28_g11[17] = s29[17];
assign s28_g11[16] = s29[16] ^ s29[29];
assign s28_g11[15] = s29[15];
assign s28_g11[14] = s29[14] ^ s29[29];
assign s28_g11[13] = s29[13] ^ s29[29];
assign s28_g11[12] = s29[12];
assign s28_g11[11] = s29[11];
assign s28_g11[10] = s29[10];
assign s28_g11[9]  = s29[9];
assign s28_g11[8]  = s29[8];
assign s28_g11[7]  = s29[7];
assign s28_g11[6]  = s29[6];
assign s28_g11[5]  = s29[5];
assign s28_g11[4]  = s29[4];
assign s28_g11[3]  = s29[3];
assign s28_g11[2]  = s29[2];
assign s28_g11[1]  = s29[1];
assign s28_g11[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s28_g12[31] = s29[31];
assign s28_g12[30] = s29[30];
assign s28_g12[29] = 1'b0;
assign s28_g12[28] = s29[28] ^ s29[29];
assign s28_g12[27] = s29[27] ^ s29[29];
assign s28_g12[26] = s29[26];
assign s28_g12[25] = s29[25] ^ s29[29];
assign s28_g12[24] = s29[24];
assign s28_g12[23] = s29[23] ^ s29[29];
assign s28_g12[22] = s29[22];
assign s28_g12[21] = s29[21] ^ s29[29];
assign s28_g12[20] = s29[20];
assign s28_g12[19] = s29[19];
assign s28_g12[18] = s29[18] ^ s29[29];
assign s28_g12[17] = s29[17];
assign s28_g12[16] = s29[16] ^ s29[29];
assign s28_g12[15] = s29[15] ^ s29[29];
assign s28_g12[14] = s29[14] ^ s29[29];
assign s28_g12[13] = s29[13] ^ s29[29];
assign s28_g12[12] = s29[12];
assign s28_g12[11] = s29[11];
assign s28_g12[10] = s29[10];
assign s28_g12[9]  = s29[9];
assign s28_g12[8]  = s29[8];
assign s28_g12[7]  = s29[7];
assign s28_g12[6]  = s29[6];
assign s28_g12[5]  = s29[5];
assign s28_g12[4]  = s29[4];
assign s28_g12[3]  = s29[3];
assign s28_g12[2]  = s29[2];
assign s28_g12[1]  = s29[1];
assign s28_g12[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s28_g13[31] = s29[31];
assign s28_g13[30] = s29[30];
assign s28_g13[29] = 1'b0;
assign s28_g13[28] = s29[28] ^ s29[29];
assign s28_g13[27] = s29[27];
assign s28_g13[26] = s29[26];
assign s28_g13[25] = s29[25] ^ s29[29];
assign s28_g13[24] = s29[24] ^ s29[29];
assign s28_g13[23] = s29[23] ^ s29[29];
assign s28_g13[22] = s29[22] ^ s29[29];
assign s28_g13[21] = s29[21] ^ s29[29];
assign s28_g13[20] = s29[20] ^ s29[29];
assign s28_g13[19] = s29[19];
assign s28_g13[18] = s29[18] ^ s29[29];
assign s28_g13[17] = s29[17] ^ s29[29];
assign s28_g13[16] = s29[16];
assign s28_g13[15] = s29[15] ^ s29[29];
assign s28_g13[14] = s29[14] ^ s29[29];
assign s28_g13[13] = s29[13] ^ s29[29];
assign s28_g13[12] = s29[12];
assign s28_g13[11] = s29[11];
assign s28_g13[10] = s29[10];
assign s28_g13[9]  = s29[9];
assign s28_g13[8]  = s29[8];
assign s28_g13[7]  = s29[7];
assign s28_g13[6]  = s29[6];
assign s28_g13[5]  = s29[5];
assign s28_g13[4]  = s29[4];
assign s28_g13[3]  = s29[3];
assign s28_g13[2]  = s29[2];
assign s28_g13[1]  = s29[1];
assign s28_g13[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s28_g14[31] = s29[31];
assign s28_g14[30] = s29[30];
assign s28_g14[29] = 1'b0;
assign s28_g14[28] = s29[28];
assign s28_g14[27] = s29[27] ^ s29[29];
assign s28_g14[26] = s29[26];
assign s28_g14[25] = s29[25];
assign s28_g14[24] = s29[24];
assign s28_g14[23] = s29[23] ^ s29[29];
assign s28_g14[22] = s29[22];
assign s28_g14[21] = s29[21];
assign s28_g14[20] = s29[20] ^ s29[29];
assign s28_g14[19] = s29[19] ^ s29[29];
assign s28_g14[18] = s29[18] ^ s29[29];
assign s28_g14[17] = s29[17];
assign s28_g14[16] = s29[16];
assign s28_g14[15] = s29[15];
assign s28_g14[14] = s29[14];
assign s28_g14[13] = s29[13] ^ s29[29];
assign s28_g14[12] = s29[12];
assign s28_g14[11] = s29[11];
assign s28_g14[10] = s29[10];
assign s28_g14[9]  = s29[9];
assign s28_g14[8]  = s29[8];
assign s28_g14[7]  = s29[7];
assign s28_g14[6]  = s29[6];
assign s28_g14[5]  = s29[5];
assign s28_g14[4]  = s29[4];
assign s28_g14[3]  = s29[3];
assign s28_g14[2]  = s29[2];
assign s28_g14[1]  = s29[1];
assign s28_g14[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s28_g15[31] = s29[31];
assign s28_g15[30] = s29[30];
assign s28_g15[29] = 1'b0;
assign s28_g15[28] = s29[28] ^ s29[29];
assign s28_g15[27] = s29[27] ^ s29[29];
assign s28_g15[26] = s29[26] ^ s29[29];
assign s28_g15[25] = s29[25] ^ s29[29];
assign s28_g15[24] = s29[24];
assign s28_g15[23] = s29[23];
assign s28_g15[22] = s29[22];
assign s28_g15[21] = s29[21];
assign s28_g15[20] = s29[20];
assign s28_g15[19] = s29[19] ^ s29[29];
assign s28_g15[18] = s29[18] ^ s29[29];
assign s28_g15[17] = s29[17];
assign s28_g15[16] = s29[16] ^ s29[29];
assign s28_g15[15] = s29[15];
assign s28_g15[14] = s29[14];
assign s28_g15[13] = s29[13] ^ s29[29];
assign s28_g15[12] = s29[12];
assign s28_g15[11] = s29[11];
assign s28_g15[10] = s29[10];
assign s28_g15[9]  = s29[9];
assign s28_g15[8]  = s29[8];
assign s28_g15[7]  = s29[7];
assign s28_g15[6]  = s29[6];
assign s28_g15[5]  = s29[5];
assign s28_g15[4]  = s29[4];
assign s28_g15[3]  = s29[3];
assign s28_g15[2]  = s29[2];
assign s28_g15[1]  = s29[1];
assign s28_g15[0]  = s29[0];

///////////////////////////////////////////////////////////////////////////
// Stage 29 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s28 =
    (poly_sel == 4'd0)  ? s28_g0  :
    (poly_sel == 4'd1)  ? s28_g1  :
    (poly_sel == 4'd2)  ? s28_g2  :
    (poly_sel == 4'd3)  ? s28_g3  :
    (poly_sel == 4'd4)  ? s28_g4  :
    (poly_sel == 4'd5)  ? s28_g5  :
    (poly_sel == 4'd6)  ? s28_g6  :
    (poly_sel == 4'd7)  ? s28_g7  :
    (poly_sel == 4'd8)  ? s28_g8  :
    (poly_sel == 4'd9)  ? s28_g9  :
    (poly_sel == 4'd10) ? s28_g10 :
    (poly_sel == 4'd11) ? s28_g11 :
    (poly_sel == 4'd12) ? s28_g12 :
    (poly_sel == 4'd13) ? s28_g13 :
    (poly_sel == 4'd14) ? s28_g14 :
                          s28_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 28 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s27_g0;
wire [31:0] s27_g1;
wire [31:0] s27_g2;
wire [31:0] s27_g3;
wire [31:0] s27_g4;
wire [31:0] s27_g5;
wire [31:0] s27_g6;
wire [31:0] s27_g7;
wire [31:0] s27_g8;
wire [31:0] s27_g9;
wire [31:0] s27_g10;
wire [31:0] s27_g11;
wire [31:0] s27_g12;
wire [31:0] s27_g13;
wire [31:0] s27_g14;
wire [31:0] s27_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s27_g0[31] = s28[31];
assign s27_g0[30] = s28[30];
assign s27_g0[29] = s28[29];
assign s27_g0[28] = 1'b0;
assign s27_g0[27] = s28[27];
assign s27_g0[26] = s28[26];
assign s27_g0[25] = s28[25] ^ s28[28];
assign s27_g0[24] = s28[24] ^ s28[28];
assign s27_g0[23] = s28[23];
assign s27_g0[22] = s28[22] ^ s28[28];
assign s27_g0[21] = s28[21];
assign s27_g0[20] = s28[20] ^ s28[28];
assign s27_g0[19] = s28[19] ^ s28[28];
assign s27_g0[18] = s28[18] ^ s28[28];
assign s27_g0[17] = s28[17];
assign s27_g0[16] = s28[16];
assign s27_g0[15] = s28[15] ^ s28[28];
assign s27_g0[14] = s28[14];
assign s27_g0[13] = s28[13];
assign s27_g0[12] = s28[12] ^ s28[28];
assign s27_g0[11] = s28[11];
assign s27_g0[10] = s28[10];
assign s27_g0[9]  = s28[9];
assign s27_g0[8]  = s28[8];
assign s27_g0[7]  = s28[7];
assign s27_g0[6]  = s28[6];
assign s27_g0[5]  = s28[5];
assign s27_g0[4]  = s28[4];
assign s27_g0[3]  = s28[3];
assign s27_g0[2]  = s28[2];
assign s27_g0[1]  = s28[1];
assign s27_g0[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s27_g1[31] = s28[31];
assign s27_g1[30] = s28[30];
assign s27_g1[29] = s28[29];
assign s27_g1[28] = 1'b0;
assign s27_g1[27] = s28[27] ^ s28[28];
assign s27_g1[26] = s28[26];
assign s27_g1[25] = s28[25];
assign s27_g1[24] = s28[24] ^ s28[28];
assign s27_g1[23] = s28[23];
assign s27_g1[22] = s28[22] ^ s28[28];
assign s27_g1[21] = s28[21];
assign s27_g1[20] = s28[20] ^ s28[28];
assign s27_g1[19] = s28[19];
assign s27_g1[18] = s28[18];
assign s27_g1[17] = s28[17] ^ s28[28];
assign s27_g1[16] = s28[16];
assign s27_g1[15] = s28[15] ^ s28[28];
assign s27_g1[14] = s28[14];
assign s27_g1[13] = s28[13] ^ s28[28];
assign s27_g1[12] = s28[12] ^ s28[28];
assign s27_g1[11] = s28[11];
assign s27_g1[10] = s28[10];
assign s27_g1[9]  = s28[9];
assign s27_g1[8]  = s28[8];
assign s27_g1[7]  = s28[7];
assign s27_g1[6]  = s28[6];
assign s27_g1[5]  = s28[5];
assign s27_g1[4]  = s28[4];
assign s27_g1[3]  = s28[3];
assign s27_g1[2]  = s28[2];
assign s27_g1[1]  = s28[1];
assign s27_g1[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s27_g2[31] = s28[31];
assign s27_g2[30] = s28[30];
assign s27_g2[29] = s28[29];
assign s27_g2[28] = 1'b0;
assign s27_g2[27] = s28[27] ^ s28[28];
assign s27_g2[26] = s28[26] ^ s28[28];
assign s27_g2[25] = s28[25];
assign s27_g2[24] = s28[24] ^ s28[28];
assign s27_g2[23] = s28[23];
assign s27_g2[22] = s28[22] ^ s28[28];
assign s27_g2[21] = s28[21];
assign s27_g2[20] = s28[20];
assign s27_g2[19] = s28[19] ^ s28[28];
assign s27_g2[18] = s28[18];
assign s27_g2[17] = s28[17] ^ s28[28];
assign s27_g2[16] = s28[16] ^ s28[28];
assign s27_g2[15] = s28[15];
assign s27_g2[14] = s28[14];
assign s27_g2[13] = s28[13];
assign s27_g2[12] = s28[12] ^ s28[28];
assign s27_g2[11] = s28[11];
assign s27_g2[10] = s28[10];
assign s27_g2[9]  = s28[9];
assign s27_g2[8]  = s28[8];
assign s27_g2[7]  = s28[7];
assign s27_g2[6]  = s28[6];
assign s27_g2[5]  = s28[5];
assign s27_g2[4]  = s28[4];
assign s27_g2[3]  = s28[3];
assign s27_g2[2]  = s28[2];
assign s27_g2[1]  = s28[1];
assign s27_g2[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s27_g3[31] = s28[31];
assign s27_g3[30] = s28[30];
assign s27_g3[29] = s28[29];
assign s27_g3[28] = 1'b0;
assign s27_g3[27] = s28[27];
assign s27_g3[26] = s28[26] ^ s28[28];
assign s27_g3[25] = s28[25];
assign s27_g3[24] = s28[24];
assign s27_g3[23] = s28[23] ^ s28[28];
assign s27_g3[22] = s28[22];
assign s27_g3[21] = s28[21] ^ s28[28];
assign s27_g3[20] = s28[20];
assign s27_g3[19] = s28[19] ^ s28[28];
assign s27_g3[18] = s28[18];
assign s27_g3[17] = s28[17] ^ s28[28];
assign s27_g3[16] = s28[16] ^ s28[28];
assign s27_g3[15] = s28[15];
assign s27_g3[14] = s28[14] ^ s28[28];
assign s27_g3[13] = s28[13];
assign s27_g3[12] = s28[12] ^ s28[28];
assign s27_g3[11] = s28[11];
assign s27_g3[10] = s28[10];
assign s27_g3[9]  = s28[9];
assign s27_g3[8]  = s28[8];
assign s27_g3[7]  = s28[7];
assign s27_g3[6]  = s28[6];
assign s27_g3[5]  = s28[5];
assign s27_g3[4]  = s28[4];
assign s27_g3[3]  = s28[3];
assign s27_g3[2]  = s28[2];
assign s27_g3[1]  = s28[1];
assign s27_g3[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s27_g4[31] = s28[31];
assign s27_g4[30] = s28[30];
assign s27_g4[29] = s28[29];
assign s27_g4[28] = 1'b0;
assign s27_g4[27] = s28[27] ^ s28[28];
assign s27_g4[26] = s28[26];
assign s27_g4[25] = s28[25] ^ s28[28];
assign s27_g4[24] = s28[24];
assign s27_g4[23] = s28[23];
assign s27_g4[22] = s28[22];
assign s27_g4[21] = s28[21] ^ s28[28];
assign s27_g4[20] = s28[20];
assign s27_g4[19] = s28[19] ^ s28[28];
assign s27_g4[18] = s28[18];
assign s27_g4[17] = s28[17];
assign s27_g4[16] = s28[16] ^ s28[28];
assign s27_g4[15] = s28[15];
assign s27_g4[14] = s28[14];
assign s27_g4[13] = s28[13];
assign s27_g4[12] = s28[12] ^ s28[28];
assign s27_g4[11] = s28[11];
assign s27_g4[10] = s28[10];
assign s27_g4[9]  = s28[9];
assign s27_g4[8]  = s28[8];
assign s27_g4[7]  = s28[7];
assign s27_g4[6]  = s28[6];
assign s27_g4[5]  = s28[5];
assign s27_g4[4]  = s28[4];
assign s27_g4[3]  = s28[3];
assign s27_g4[2]  = s28[2];
assign s27_g4[1]  = s28[1];
assign s27_g4[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s27_g5[31] = s28[31];
assign s27_g5[30] = s28[30];
assign s27_g5[29] = s28[29];
assign s27_g5[28] = 1'b0;
assign s27_g5[27] = s28[27];
assign s27_g5[26] = s28[26] ^ s28[28];
assign s27_g5[25] = s28[25] ^ s28[28];
assign s27_g5[24] = s28[24] ^ s28[28];
assign s27_g5[23] = s28[23] ^ s28[28];
assign s27_g5[22] = s28[22] ^ s28[28];
assign s27_g5[21] = s28[21] ^ s28[28];
assign s27_g5[20] = s28[20];
assign s27_g5[19] = s28[19] ^ s28[28];
assign s27_g5[18] = s28[18] ^ s28[28];
assign s27_g5[17] = s28[17] ^ s28[28];
assign s27_g5[16] = s28[16];
assign s27_g5[15] = s28[15] ^ s28[28];
assign s27_g5[14] = s28[14] ^ s28[28];
assign s27_g5[13] = s28[13];
assign s27_g5[12] = s28[12] ^ s28[28];
assign s27_g5[11] = s28[11];
assign s27_g5[10] = s28[10];
assign s27_g5[9]  = s28[9];
assign s27_g5[8]  = s28[8];
assign s27_g5[7]  = s28[7];
assign s27_g5[6]  = s28[6];
assign s27_g5[5]  = s28[5];
assign s27_g5[4]  = s28[4];
assign s27_g5[3]  = s28[3];
assign s27_g5[2]  = s28[2];
assign s27_g5[1]  = s28[1];
assign s27_g5[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s27_g6[31] = s28[31];
assign s27_g6[30] = s28[30];
assign s27_g6[29] = s28[29];
assign s27_g6[28] = 1'b0;
assign s27_g6[27] = s28[27] ^ s28[28];
assign s27_g6[26] = s28[26];
assign s27_g6[25] = s28[25] ^ s28[28];
assign s27_g6[24] = s28[24];
assign s27_g6[23] = s28[23];
assign s27_g6[22] = s28[22];
assign s27_g6[21] = s28[21] ^ s28[28];
assign s27_g6[20] = s28[20] ^ s28[28];
assign s27_g6[19] = s28[19];
assign s27_g6[18] = s28[18];
assign s27_g6[17] = s28[17];
assign s27_g6[16] = s28[16] ^ s28[28];
assign s27_g6[15] = s28[15] ^ s28[28];
assign s27_g6[14] = s28[14];
assign s27_g6[13] = s28[13] ^ s28[28];
assign s27_g6[12] = s28[12] ^ s28[28];
assign s27_g6[11] = s28[11];
assign s27_g6[10] = s28[10];
assign s27_g6[9]  = s28[9];
assign s27_g6[8]  = s28[8];
assign s27_g6[7]  = s28[7];
assign s27_g6[6]  = s28[6];
assign s27_g6[5]  = s28[5];
assign s27_g6[4]  = s28[4];
assign s27_g6[3]  = s28[3];
assign s27_g6[2]  = s28[2];
assign s27_g6[1]  = s28[1];
assign s27_g6[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s27_g7[31] = s28[31];
assign s27_g7[30] = s28[30];
assign s27_g7[29] = s28[29];
assign s27_g7[28] = 1'b0;
assign s27_g7[27] = s28[27];
assign s27_g7[26] = s28[26] ^ s28[28];
assign s27_g7[25] = s28[25] ^ s28[28];
assign s27_g7[24] = s28[24] ^ s28[28];
assign s27_g7[23] = s28[23] ^ s28[28];
assign s27_g7[22] = s28[22] ^ s28[28];
assign s27_g7[21] = s28[21];
assign s27_g7[20] = s28[20];
assign s27_g7[19] = s28[19] ^ s28[28];
assign s27_g7[18] = s28[18];
assign s27_g7[17] = s28[17] ^ s28[28];
assign s27_g7[16] = s28[16];
assign s27_g7[15] = s28[15];
assign s27_g7[14] = s28[14];
assign s27_g7[13] = s28[13];
assign s27_g7[12] = s28[12] ^ s28[28];
assign s27_g7[11] = s28[11];
assign s27_g7[10] = s28[10];
assign s27_g7[9]  = s28[9];
assign s27_g7[8]  = s28[8];
assign s27_g7[7]  = s28[7];
assign s27_g7[6]  = s28[6];
assign s27_g7[5]  = s28[5];
assign s27_g7[4]  = s28[4];
assign s27_g7[3]  = s28[3];
assign s27_g7[2]  = s28[2];
assign s27_g7[1]  = s28[1];
assign s27_g7[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s27_g8[31] = s28[31];
assign s27_g8[30] = s28[30];
assign s27_g8[29] = s28[29];
assign s27_g8[28] = 1'b0;
assign s27_g8[27] = s28[27] ^ s28[28];
assign s27_g8[26] = s28[26] ^ s28[28];
assign s27_g8[25] = s28[25];
assign s27_g8[24] = s28[24];
assign s27_g8[23] = s28[23];
assign s27_g8[22] = s28[22] ^ s28[28];
assign s27_g8[21] = s28[21];
assign s27_g8[20] = s28[20] ^ s28[28];
assign s27_g8[19] = s28[19];
assign s27_g8[18] = s28[18] ^ s28[28];
assign s27_g8[17] = s28[17];
assign s27_g8[16] = s28[16] ^ s28[28];
assign s27_g8[15] = s28[15];
assign s27_g8[14] = s28[14];
assign s27_g8[13] = s28[13] ^ s28[28];
assign s27_g8[12] = s28[12] ^ s28[28];
assign s27_g8[11] = s28[11];
assign s27_g8[10] = s28[10];
assign s27_g8[9]  = s28[9];
assign s27_g8[8]  = s28[8];
assign s27_g8[7]  = s28[7];
assign s27_g8[6]  = s28[6];
assign s27_g8[5]  = s28[5];
assign s27_g8[4]  = s28[4];
assign s27_g8[3]  = s28[3];
assign s27_g8[2]  = s28[2];
assign s27_g8[1]  = s28[1];
assign s27_g8[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s27_g9[31] = s28[31];
assign s27_g9[30] = s28[30];
assign s27_g9[29] = s28[29];
assign s27_g9[28] = 1'b0;
assign s27_g9[27] = s28[27];
assign s27_g9[26] = s28[26] ^ s28[28];
assign s27_g9[25] = s28[25] ^ s28[28];
assign s27_g9[24] = s28[24] ^ s28[28];
assign s27_g9[23] = s28[23] ^ s28[28];
assign s27_g9[22] = s28[22] ^ s28[28];
assign s27_g9[21] = s28[21];
assign s27_g9[20] = s28[20] ^ s28[28];
assign s27_g9[19] = s28[19] ^ s28[28];
assign s27_g9[18] = s28[18] ^ s28[28];
assign s27_g9[17] = s28[17];
assign s27_g9[16] = s28[16];
assign s27_g9[15] = s28[15];
assign s27_g9[14] = s28[14] ^ s28[28];
assign s27_g9[13] = s28[13];
assign s27_g9[12] = s28[12] ^ s28[28];
assign s27_g9[11] = s28[11];
assign s27_g9[10] = s28[10];
assign s27_g9[9]  = s28[9];
assign s27_g9[8]  = s28[8];
assign s27_g9[7]  = s28[7];
assign s27_g9[6]  = s28[6];
assign s27_g9[5]  = s28[5];
assign s27_g9[4]  = s28[4];
assign s27_g9[3]  = s28[3];
assign s27_g9[2]  = s28[2];
assign s27_g9[1]  = s28[1];
assign s27_g9[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s27_g10[31] = s28[31];
assign s27_g10[30] = s28[30];
assign s27_g10[29] = s28[29];
assign s27_g10[28] = 1'b0;
assign s27_g10[27] = s28[27];
assign s27_g10[26] = s28[26];
assign s27_g10[25] = s28[25];
assign s27_g10[24] = s28[24];
assign s27_g10[23] = s28[23] ^ s28[28];
assign s27_g10[22] = s28[22] ^ s28[28];
assign s27_g10[21] = s28[21];
assign s27_g10[20] = s28[20] ^ s28[28];
assign s27_g10[19] = s28[19] ^ s28[28];
assign s27_g10[18] = s28[18];
assign s27_g10[17] = s28[17];
assign s27_g10[16] = s28[16];
assign s27_g10[15] = s28[15];
assign s27_g10[14] = s28[14];
assign s27_g10[13] = s28[13] ^ s28[28];
assign s27_g10[12] = s28[12] ^ s28[28];
assign s27_g10[11] = s28[11];
assign s27_g10[10] = s28[10];
assign s27_g10[9]  = s28[9];
assign s27_g10[8]  = s28[8];
assign s27_g10[7]  = s28[7];
assign s27_g10[6]  = s28[6];
assign s27_g10[5]  = s28[5];
assign s27_g10[4]  = s28[4];
assign s27_g10[3]  = s28[3];
assign s27_g10[2]  = s28[2];
assign s27_g10[1]  = s28[1];
assign s27_g10[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s27_g11[31] = s28[31];
assign s27_g11[30] = s28[30];
assign s27_g11[29] = s28[29];
assign s27_g11[28] = 1'b0;
assign s27_g11[27] = s28[27] ^ s28[28];
assign s27_g11[26] = s28[26];
assign s27_g11[25] = s28[25] ^ s28[28];
assign s27_g11[24] = s28[24] ^ s28[28];
assign s27_g11[23] = s28[23];
assign s27_g11[22] = s28[22];
assign s27_g11[21] = s28[21] ^ s28[28];
assign s27_g11[20] = s28[20];
assign s27_g11[19] = s28[19] ^ s28[28];
assign s27_g11[18] = s28[18] ^ s28[28];
assign s27_g11[17] = s28[17] ^ s28[28];
assign s27_g11[16] = s28[16];
assign s27_g11[15] = s28[15] ^ s28[28];
assign s27_g11[14] = s28[14];
assign s27_g11[13] = s28[13] ^ s28[28];
assign s27_g11[12] = s28[12] ^ s28[28];
assign s27_g11[11] = s28[11];
assign s27_g11[10] = s28[10];
assign s27_g11[9]  = s28[9];
assign s27_g11[8]  = s28[8];
assign s27_g11[7]  = s28[7];
assign s27_g11[6]  = s28[6];
assign s27_g11[5]  = s28[5];
assign s27_g11[4]  = s28[4];
assign s27_g11[3]  = s28[3];
assign s27_g11[2]  = s28[2];
assign s27_g11[1]  = s28[1];
assign s27_g11[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s27_g12[31] = s28[31];
assign s27_g12[30] = s28[30];
assign s27_g12[29] = s28[29];
assign s27_g12[28] = 1'b0;
assign s27_g12[27] = s28[27] ^ s28[28];
assign s27_g12[26] = s28[26] ^ s28[28];
assign s27_g12[25] = s28[25];
assign s27_g12[24] = s28[24] ^ s28[28];
assign s27_g12[23] = s28[23];
assign s27_g12[22] = s28[22] ^ s28[28];
assign s27_g12[21] = s28[21];
assign s27_g12[20] = s28[20] ^ s28[28];
assign s27_g12[19] = s28[19];
assign s27_g12[18] = s28[18];
assign s27_g12[17] = s28[17] ^ s28[28];
assign s27_g12[16] = s28[16];
assign s27_g12[15] = s28[15] ^ s28[28];
assign s27_g12[14] = s28[14] ^ s28[28];
assign s27_g12[13] = s28[13] ^ s28[28];
assign s27_g12[12] = s28[12] ^ s28[28];
assign s27_g12[11] = s28[11];
assign s27_g12[10] = s28[10];
assign s27_g12[9]  = s28[9];
assign s27_g12[8]  = s28[8];
assign s27_g12[7]  = s28[7];
assign s27_g12[6]  = s28[6];
assign s27_g12[5]  = s28[5];
assign s27_g12[4]  = s28[4];
assign s27_g12[3]  = s28[3];
assign s27_g12[2]  = s28[2];
assign s27_g12[1]  = s28[1];
assign s27_g12[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s27_g13[31] = s28[31];
assign s27_g13[30] = s28[30];
assign s27_g13[29] = s28[29];
assign s27_g13[28] = 1'b0;
assign s27_g13[27] = s28[27] ^ s28[28];
assign s27_g13[26] = s28[26];
assign s27_g13[25] = s28[25];
assign s27_g13[24] = s28[24] ^ s28[28];
assign s27_g13[23] = s28[23] ^ s28[28];
assign s27_g13[22] = s28[22] ^ s28[28];
assign s27_g13[21] = s28[21] ^ s28[28];
assign s27_g13[20] = s28[20] ^ s28[28];
assign s27_g13[19] = s28[19] ^ s28[28];
assign s27_g13[18] = s28[18];
assign s27_g13[17] = s28[17] ^ s28[28];
assign s27_g13[16] = s28[16] ^ s28[28];
assign s27_g13[15] = s28[15];
assign s27_g13[14] = s28[14] ^ s28[28];
assign s27_g13[13] = s28[13] ^ s28[28];
assign s27_g13[12] = s28[12] ^ s28[28];
assign s27_g13[11] = s28[11];
assign s27_g13[10] = s28[10];
assign s27_g13[9]  = s28[9];
assign s27_g13[8]  = s28[8];
assign s27_g13[7]  = s28[7];
assign s27_g13[6]  = s28[6];
assign s27_g13[5]  = s28[5];
assign s27_g13[4]  = s28[4];
assign s27_g13[3]  = s28[3];
assign s27_g13[2]  = s28[2];
assign s27_g13[1]  = s28[1];
assign s27_g13[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s27_g14[31] = s28[31];
assign s27_g14[30] = s28[30];
assign s27_g14[29] = s28[29];
assign s27_g14[28] = 1'b0;
assign s27_g14[27] = s28[27];
assign s27_g14[26] = s28[26] ^ s28[28];
assign s27_g14[25] = s28[25];
assign s27_g14[24] = s28[24];
assign s27_g14[23] = s28[23];
assign s27_g14[22] = s28[22] ^ s28[28];
assign s27_g14[21] = s28[21];
assign s27_g14[20] = s28[20];
assign s27_g14[19] = s28[19] ^ s28[28];
assign s27_g14[18] = s28[18] ^ s28[28];
assign s27_g14[17] = s28[17] ^ s28[28];
assign s27_g14[16] = s28[16];
assign s27_g14[15] = s28[15];
assign s27_g14[14] = s28[14];
assign s27_g14[13] = s28[13];
assign s27_g14[12] = s28[12] ^ s28[28];
assign s27_g14[11] = s28[11];
assign s27_g14[10] = s28[10];
assign s27_g14[9]  = s28[9];
assign s27_g14[8]  = s28[8];
assign s27_g14[7]  = s28[7];
assign s27_g14[6]  = s28[6];
assign s27_g14[5]  = s28[5];
assign s27_g14[4]  = s28[4];
assign s27_g14[3]  = s28[3];
assign s27_g14[2]  = s28[2];
assign s27_g14[1]  = s28[1];
assign s27_g14[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s27_g15[31] = s28[31];
assign s27_g15[30] = s28[30];
assign s27_g15[29] = s28[29];
assign s27_g15[28] = 1'b0;
assign s27_g15[27] = s28[27] ^ s28[28];
assign s27_g15[26] = s28[26] ^ s28[28];
assign s27_g15[25] = s28[25] ^ s28[28];
assign s27_g15[24] = s28[24] ^ s28[28];
assign s27_g15[23] = s28[23];
assign s27_g15[22] = s28[22];
assign s27_g15[21] = s28[21];
assign s27_g15[20] = s28[20];
assign s27_g15[19] = s28[19];
assign s27_g15[18] = s28[18] ^ s28[28];
assign s27_g15[17] = s28[17] ^ s28[28];
assign s27_g15[16] = s28[16];
assign s27_g15[15] = s28[15] ^ s28[28];
assign s27_g15[14] = s28[14];
assign s27_g15[13] = s28[13];
assign s27_g15[12] = s28[12] ^ s28[28];
assign s27_g15[11] = s28[11];
assign s27_g15[10] = s28[10];
assign s27_g15[9]  = s28[9];
assign s27_g15[8]  = s28[8];
assign s27_g15[7]  = s28[7];
assign s27_g15[6]  = s28[6];
assign s27_g15[5]  = s28[5];
assign s27_g15[4]  = s28[4];
assign s27_g15[3]  = s28[3];
assign s27_g15[2]  = s28[2];
assign s27_g15[1]  = s28[1];
assign s27_g15[0]  = s28[0];

///////////////////////////////////////////////////////////////////////////
// Stage 28 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s27 =
    (poly_sel == 4'd0)  ? s27_g0  :
    (poly_sel == 4'd1)  ? s27_g1  :
    (poly_sel == 4'd2)  ? s27_g2  :
    (poly_sel == 4'd3)  ? s27_g3  :
    (poly_sel == 4'd4)  ? s27_g4  :
    (poly_sel == 4'd5)  ? s27_g5  :
    (poly_sel == 4'd6)  ? s27_g6  :
    (poly_sel == 4'd7)  ? s27_g7  :
    (poly_sel == 4'd8)  ? s27_g8  :
    (poly_sel == 4'd9)  ? s27_g9  :
    (poly_sel == 4'd10) ? s27_g10 :
    (poly_sel == 4'd11) ? s27_g11 :
    (poly_sel == 4'd12) ? s27_g12 :
    (poly_sel == 4'd13) ? s27_g13 :
    (poly_sel == 4'd14) ? s27_g14 :
                          s27_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 27 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s26_g0;
wire [31:0] s26_g1;
wire [31:0] s26_g2;
wire [31:0] s26_g3;
wire [31:0] s26_g4;
wire [31:0] s26_g5;
wire [31:0] s26_g6;
wire [31:0] s26_g7;
wire [31:0] s26_g8;
wire [31:0] s26_g9;
wire [31:0] s26_g10;
wire [31:0] s26_g11;
wire [31:0] s26_g12;
wire [31:0] s26_g13;
wire [31:0] s26_g14;
wire [31:0] s26_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s26_g0[31] = s27[31];
assign s26_g0[30] = s27[30];
assign s26_g0[29] = s27[29];
assign s26_g0[28] = s27[28];
assign s26_g0[27] = 1'b0;
assign s26_g0[26] = s27[26];
assign s26_g0[25] = s27[25];
assign s26_g0[24] = s27[24] ^ s27[27];
assign s26_g0[23] = s27[23] ^ s27[27];
assign s26_g0[22] = s27[22];
assign s26_g0[21] = s27[21] ^ s27[27];
assign s26_g0[20] = s27[20];
assign s26_g0[19] = s27[19] ^ s27[27];
assign s26_g0[18] = s27[18] ^ s27[27];
assign s26_g0[17] = s27[17] ^ s27[27];
assign s26_g0[16] = s27[16];
assign s26_g0[15] = s27[15];
assign s26_g0[14] = s27[14] ^ s27[27];
assign s26_g0[13] = s27[13];
assign s26_g0[12] = s27[12];
assign s26_g0[11] = s27[11] ^ s27[27];
assign s26_g0[10] = s27[10];
assign s26_g0[9]  = s27[9];
assign s26_g0[8]  = s27[8];
assign s26_g0[7]  = s27[7];
assign s26_g0[6]  = s27[6];
assign s26_g0[5]  = s27[5];
assign s26_g0[4]  = s27[4];
assign s26_g0[3]  = s27[3];
assign s26_g0[2]  = s27[2];
assign s26_g0[1]  = s27[1];
assign s26_g0[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s26_g1[31] = s27[31];
assign s26_g1[30] = s27[30];
assign s26_g1[29] = s27[29];
assign s26_g1[28] = s27[28];
assign s26_g1[27] = 1'b0;
assign s26_g1[26] = s27[26] ^ s27[27];
assign s26_g1[25] = s27[25];
assign s26_g1[24] = s27[24];
assign s26_g1[23] = s27[23] ^ s27[27];
assign s26_g1[22] = s27[22];
assign s26_g1[21] = s27[21] ^ s27[27];
assign s26_g1[20] = s27[20];
assign s26_g1[19] = s27[19] ^ s27[27];
assign s26_g1[18] = s27[18];
assign s26_g1[17] = s27[17];
assign s26_g1[16] = s27[16] ^ s27[27];
assign s26_g1[15] = s27[15];
assign s26_g1[14] = s27[14] ^ s27[27];
assign s26_g1[13] = s27[13];
assign s26_g1[12] = s27[12] ^ s27[27];
assign s26_g1[11] = s27[11] ^ s27[27];
assign s26_g1[10] = s27[10];
assign s26_g1[9]  = s27[9];
assign s26_g1[8]  = s27[8];
assign s26_g1[7]  = s27[7];
assign s26_g1[6]  = s27[6];
assign s26_g1[5]  = s27[5];
assign s26_g1[4]  = s27[4];
assign s26_g1[3]  = s27[3];
assign s26_g1[2]  = s27[2];
assign s26_g1[1]  = s27[1];
assign s26_g1[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s26_g2[31] = s27[31];
assign s26_g2[30] = s27[30];
assign s26_g2[29] = s27[29];
assign s26_g2[28] = s27[28];
assign s26_g2[27] = 1'b0;
assign s26_g2[26] = s27[26] ^ s27[27];
assign s26_g2[25] = s27[25] ^ s27[27];
assign s26_g2[24] = s27[24];
assign s26_g2[23] = s27[23] ^ s27[27];
assign s26_g2[22] = s27[22];
assign s26_g2[21] = s27[21] ^ s27[27];
assign s26_g2[20] = s27[20];
assign s26_g2[19] = s27[19];
assign s26_g2[18] = s27[18] ^ s27[27];
assign s26_g2[17] = s27[17];
assign s26_g2[16] = s27[16] ^ s27[27];
assign s26_g2[15] = s27[15] ^ s27[27];
assign s26_g2[14] = s27[14];
assign s26_g2[13] = s27[13];
assign s26_g2[12] = s27[12];
assign s26_g2[11] = s27[11] ^ s27[27];
assign s26_g2[10] = s27[10];
assign s26_g2[9]  = s27[9];
assign s26_g2[8]  = s27[8];
assign s26_g2[7]  = s27[7];
assign s26_g2[6]  = s27[6];
assign s26_g2[5]  = s27[5];
assign s26_g2[4]  = s27[4];
assign s26_g2[3]  = s27[3];
assign s26_g2[2]  = s27[2];
assign s26_g2[1]  = s27[1];
assign s26_g2[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s26_g3[31] = s27[31];
assign s26_g3[30] = s27[30];
assign s26_g3[29] = s27[29];
assign s26_g3[28] = s27[28];
assign s26_g3[27] = 1'b0;
assign s26_g3[26] = s27[26];
assign s26_g3[25] = s27[25] ^ s27[27];
assign s26_g3[24] = s27[24];
assign s26_g3[23] = s27[23];
assign s26_g3[22] = s27[22] ^ s27[27];
assign s26_g3[21] = s27[21];
assign s26_g3[20] = s27[20] ^ s27[27];
assign s26_g3[19] = s27[19];
assign s26_g3[18] = s27[18] ^ s27[27];
assign s26_g3[17] = s27[17];
assign s26_g3[16] = s27[16] ^ s27[27];
assign s26_g3[15] = s27[15] ^ s27[27];
assign s26_g3[14] = s27[14];
assign s26_g3[13] = s27[13] ^ s27[27];
assign s26_g3[12] = s27[12];
assign s26_g3[11] = s27[11] ^ s27[27];
assign s26_g3[10] = s27[10];
assign s26_g3[9]  = s27[9];
assign s26_g3[8]  = s27[8];
assign s26_g3[7]  = s27[7];
assign s26_g3[6]  = s27[6];
assign s26_g3[5]  = s27[5];
assign s26_g3[4]  = s27[4];
assign s26_g3[3]  = s27[3];
assign s26_g3[2]  = s27[2];
assign s26_g3[1]  = s27[1];
assign s26_g3[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s26_g4[31] = s27[31];
assign s26_g4[30] = s27[30];
assign s26_g4[29] = s27[29];
assign s26_g4[28] = s27[28];
assign s26_g4[27] = 1'b0;
assign s26_g4[26] = s27[26] ^ s27[27];
assign s26_g4[25] = s27[25];
assign s26_g4[24] = s27[24] ^ s27[27];
assign s26_g4[23] = s27[23];
assign s26_g4[22] = s27[22];
assign s26_g4[21] = s27[21];
assign s26_g4[20] = s27[20] ^ s27[27];
assign s26_g4[19] = s27[19];
assign s26_g4[18] = s27[18] ^ s27[27];
assign s26_g4[17] = s27[17];
assign s26_g4[16] = s27[16];
assign s26_g4[15] = s27[15] ^ s27[27];
assign s26_g4[14] = s27[14];
assign s26_g4[13] = s27[13];
assign s26_g4[12] = s27[12];
assign s26_g4[11] = s27[11] ^ s27[27];
assign s26_g4[10] = s27[10];
assign s26_g4[9]  = s27[9];
assign s26_g4[8]  = s27[8];
assign s26_g4[7]  = s27[7];
assign s26_g4[6]  = s27[6];
assign s26_g4[5]  = s27[5];
assign s26_g4[4]  = s27[4];
assign s26_g4[3]  = s27[3];
assign s26_g4[2]  = s27[2];
assign s26_g4[1]  = s27[1];
assign s26_g4[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s26_g5[31] = s27[31];
assign s26_g5[30] = s27[30];
assign s26_g5[29] = s27[29];
assign s26_g5[28] = s27[28];
assign s26_g5[27] = 1'b0;
assign s26_g5[26] = s27[26];
assign s26_g5[25] = s27[25] ^ s27[27];
assign s26_g5[24] = s27[24] ^ s27[27];
assign s26_g5[23] = s27[23] ^ s27[27];
assign s26_g5[22] = s27[22] ^ s27[27];
assign s26_g5[21] = s27[21] ^ s27[27];
assign s26_g5[20] = s27[20] ^ s27[27];
assign s26_g5[19] = s27[19];
assign s26_g5[18] = s27[18] ^ s27[27];
assign s26_g5[17] = s27[17] ^ s27[27];
assign s26_g5[16] = s27[16] ^ s27[27];
assign s26_g5[15] = s27[15];
assign s26_g5[14] = s27[14] ^ s27[27];
assign s26_g5[13] = s27[13] ^ s27[27];
assign s26_g5[12] = s27[12];
assign s26_g5[11] = s27[11] ^ s27[27];
assign s26_g5[10] = s27[10];
assign s26_g5[9]  = s27[9];
assign s26_g5[8]  = s27[8];
assign s26_g5[7]  = s27[7];
assign s26_g5[6]  = s27[6];
assign s26_g5[5]  = s27[5];
assign s26_g5[4]  = s27[4];
assign s26_g5[3]  = s27[3];
assign s26_g5[2]  = s27[2];
assign s26_g5[1]  = s27[1];
assign s26_g5[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s26_g6[31] = s27[31];
assign s26_g6[30] = s27[30];
assign s26_g6[29] = s27[29];
assign s26_g6[28] = s27[28];
assign s26_g6[27] = 1'b0;
assign s26_g6[26] = s27[26] ^ s27[27];
assign s26_g6[25] = s27[25];
assign s26_g6[24] = s27[24] ^ s27[27];
assign s26_g6[23] = s27[23];
assign s26_g6[22] = s27[22];
assign s26_g6[21] = s27[21];
assign s26_g6[20] = s27[20] ^ s27[27];
assign s26_g6[19] = s27[19] ^ s27[27];
assign s26_g6[18] = s27[18];
assign s26_g6[17] = s27[17];
assign s26_g6[16] = s27[16];
assign s26_g6[15] = s27[15] ^ s27[27];
assign s26_g6[14] = s27[14] ^ s27[27];
assign s26_g6[13] = s27[13];
assign s26_g6[12] = s27[12] ^ s27[27];
assign s26_g6[11] = s27[11] ^ s27[27];
assign s26_g6[10] = s27[10];
assign s26_g6[9]  = s27[9];
assign s26_g6[8]  = s27[8];
assign s26_g6[7]  = s27[7];
assign s26_g6[6]  = s27[6];
assign s26_g6[5]  = s27[5];
assign s26_g6[4]  = s27[4];
assign s26_g6[3]  = s27[3];
assign s26_g6[2]  = s27[2];
assign s26_g6[1]  = s27[1];
assign s26_g6[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s26_g7[31] = s27[31];
assign s26_g7[30] = s27[30];
assign s26_g7[29] = s27[29];
assign s26_g7[28] = s27[28];
assign s26_g7[27] = 1'b0;
assign s26_g7[26] = s27[26];
assign s26_g7[25] = s27[25] ^ s27[27];
assign s26_g7[24] = s27[24] ^ s27[27];
assign s26_g7[23] = s27[23] ^ s27[27];
assign s26_g7[22] = s27[22] ^ s27[27];
assign s26_g7[21] = s27[21] ^ s27[27];
assign s26_g7[20] = s27[20];
assign s26_g7[19] = s27[19];
assign s26_g7[18] = s27[18] ^ s27[27];
assign s26_g7[17] = s27[17];
assign s26_g7[16] = s27[16] ^ s27[27];
assign s26_g7[15] = s27[15];
assign s26_g7[14] = s27[14];
assign s26_g7[13] = s27[13];
assign s26_g7[12] = s27[12];
assign s26_g7[11] = s27[11] ^ s27[27];
assign s26_g7[10] = s27[10];
assign s26_g7[9]  = s27[9];
assign s26_g7[8]  = s27[8];
assign s26_g7[7]  = s27[7];
assign s26_g7[6]  = s27[6];
assign s26_g7[5]  = s27[5];
assign s26_g7[4]  = s27[4];
assign s26_g7[3]  = s27[3];
assign s26_g7[2]  = s27[2];
assign s26_g7[1]  = s27[1];
assign s26_g7[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s26_g8[31] = s27[31];
assign s26_g8[30] = s27[30];
assign s26_g8[29] = s27[29];
assign s26_g8[28] = s27[28];
assign s26_g8[27] = 1'b0;
assign s26_g8[26] = s27[26] ^ s27[27];
assign s26_g8[25] = s27[25] ^ s27[27];
assign s26_g8[24] = s27[24];
assign s26_g8[23] = s27[23];
assign s26_g8[22] = s27[22];
assign s26_g8[21] = s27[21] ^ s27[27];
assign s26_g8[20] = s27[20];
assign s26_g8[19] = s27[19] ^ s27[27];
assign s26_g8[18] = s27[18];
assign s26_g8[17] = s27[17] ^ s27[27];
assign s26_g8[16] = s27[16];
assign s26_g8[15] = s27[15] ^ s27[27];
assign s26_g8[14] = s27[14];
assign s26_g8[13] = s27[13];
assign s26_g8[12] = s27[12] ^ s27[27];
assign s26_g8[11] = s27[11] ^ s27[27];
assign s26_g8[10] = s27[10];
assign s26_g8[9]  = s27[9];
assign s26_g8[8]  = s27[8];
assign s26_g8[7]  = s27[7];
assign s26_g8[6]  = s27[6];
assign s26_g8[5]  = s27[5];
assign s26_g8[4]  = s27[4];
assign s26_g8[3]  = s27[3];
assign s26_g8[2]  = s27[2];
assign s26_g8[1]  = s27[1];
assign s26_g8[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s26_g9[31] = s27[31];
assign s26_g9[30] = s27[30];
assign s26_g9[29] = s27[29];
assign s26_g9[28] = s27[28];
assign s26_g9[27] = 1'b0;
assign s26_g9[26] = s27[26];
assign s26_g9[25] = s27[25] ^ s27[27];
assign s26_g9[24] = s27[24] ^ s27[27];
assign s26_g9[23] = s27[23] ^ s27[27];
assign s26_g9[22] = s27[22] ^ s27[27];
assign s26_g9[21] = s27[21] ^ s27[27];
assign s26_g9[20] = s27[20];
assign s26_g9[19] = s27[19] ^ s27[27];
assign s26_g9[18] = s27[18] ^ s27[27];
assign s26_g9[17] = s27[17] ^ s27[27];
assign s26_g9[16] = s27[16];
assign s26_g9[15] = s27[15];
assign s26_g9[14] = s27[14];
assign s26_g9[13] = s27[13] ^ s27[27];
assign s26_g9[12] = s27[12];
assign s26_g9[11] = s27[11] ^ s27[27];
assign s26_g9[10] = s27[10];
assign s26_g9[9]  = s27[9];
assign s26_g9[8]  = s27[8];
assign s26_g9[7]  = s27[7];
assign s26_g9[6]  = s27[6];
assign s26_g9[5]  = s27[5];
assign s26_g9[4]  = s27[4];
assign s26_g9[3]  = s27[3];
assign s26_g9[2]  = s27[2];
assign s26_g9[1]  = s27[1];
assign s26_g9[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s26_g10[31] = s27[31];
assign s26_g10[30] = s27[30];
assign s26_g10[29] = s27[29];
assign s26_g10[28] = s27[28];
assign s26_g10[27] = 1'b0;
assign s26_g10[26] = s27[26];
assign s26_g10[25] = s27[25];
assign s26_g10[24] = s27[24];
assign s26_g10[23] = s27[23];
assign s26_g10[22] = s27[22] ^ s27[27];
assign s26_g10[21] = s27[21] ^ s27[27];
assign s26_g10[20] = s27[20];
assign s26_g10[19] = s27[19] ^ s27[27];
assign s26_g10[18] = s27[18] ^ s27[27];
assign s26_g10[17] = s27[17];
assign s26_g10[16] = s27[16];
assign s26_g10[15] = s27[15];
assign s26_g10[14] = s27[14];
assign s26_g10[13] = s27[13];
assign s26_g10[12] = s27[12] ^ s27[27];
assign s26_g10[11] = s27[11] ^ s27[27];
assign s26_g10[10] = s27[10];
assign s26_g10[9]  = s27[9];
assign s26_g10[8]  = s27[8];
assign s26_g10[7]  = s27[7];
assign s26_g10[6]  = s27[6];
assign s26_g10[5]  = s27[5];
assign s26_g10[4]  = s27[4];
assign s26_g10[3]  = s27[3];
assign s26_g10[2]  = s27[2];
assign s26_g10[1]  = s27[1];
assign s26_g10[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s26_g11[31] = s27[31];
assign s26_g11[30] = s27[30];
assign s26_g11[29] = s27[29];
assign s26_g11[28] = s27[28];
assign s26_g11[27] = 1'b0;
assign s26_g11[26] = s27[26] ^ s27[27];
assign s26_g11[25] = s27[25];
assign s26_g11[24] = s27[24] ^ s27[27];
assign s26_g11[23] = s27[23] ^ s27[27];
assign s26_g11[22] = s27[22];
assign s26_g11[21] = s27[21];
assign s26_g11[20] = s27[20] ^ s27[27];
assign s26_g11[19] = s27[19];
assign s26_g11[18] = s27[18] ^ s27[27];
assign s26_g11[17] = s27[17] ^ s27[27];
assign s26_g11[16] = s27[16] ^ s27[27];
assign s26_g11[15] = s27[15];
assign s26_g11[14] = s27[14] ^ s27[27];
assign s26_g11[13] = s27[13];
assign s26_g11[12] = s27[12] ^ s27[27];
assign s26_g11[11] = s27[11] ^ s27[27];
assign s26_g11[10] = s27[10];
assign s26_g11[9]  = s27[9];
assign s26_g11[8]  = s27[8];
assign s26_g11[7]  = s27[7];
assign s26_g11[6]  = s27[6];
assign s26_g11[5]  = s27[5];
assign s26_g11[4]  = s27[4];
assign s26_g11[3]  = s27[3];
assign s26_g11[2]  = s27[2];
assign s26_g11[1]  = s27[1];
assign s26_g11[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s26_g12[31] = s27[31];
assign s26_g12[30] = s27[30];
assign s26_g12[29] = s27[29];
assign s26_g12[28] = s27[28];
assign s26_g12[27] = 1'b0;
assign s26_g12[26] = s27[26] ^ s27[27];
assign s26_g12[25] = s27[25] ^ s27[27];
assign s26_g12[24] = s27[24];
assign s26_g12[23] = s27[23] ^ s27[27];
assign s26_g12[22] = s27[22];
assign s26_g12[21] = s27[21] ^ s27[27];
assign s26_g12[20] = s27[20];
assign s26_g12[19] = s27[19] ^ s27[27];
assign s26_g12[18] = s27[18];
assign s26_g12[17] = s27[17];
assign s26_g12[16] = s27[16] ^ s27[27];
assign s26_g12[15] = s27[15];
assign s26_g12[14] = s27[14] ^ s27[27];
assign s26_g12[13] = s27[13] ^ s27[27];
assign s26_g12[12] = s27[12] ^ s27[27];
assign s26_g12[11] = s27[11] ^ s27[27];
assign s26_g12[10] = s27[10];
assign s26_g12[9]  = s27[9];
assign s26_g12[8]  = s27[8];
assign s26_g12[7]  = s27[7];
assign s26_g12[6]  = s27[6];
assign s26_g12[5]  = s27[5];
assign s26_g12[4]  = s27[4];
assign s26_g12[3]  = s27[3];
assign s26_g12[2]  = s27[2];
assign s26_g12[1]  = s27[1];
assign s26_g12[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s26_g13[31] = s27[31];
assign s26_g13[30] = s27[30];
assign s26_g13[29] = s27[29];
assign s26_g13[28] = s27[28];
assign s26_g13[27] = 1'b0;
assign s26_g13[26] = s27[26] ^ s27[27];
assign s26_g13[25] = s27[25];
assign s26_g13[24] = s27[24];
assign s26_g13[23] = s27[23] ^ s27[27];
assign s26_g13[22] = s27[22] ^ s27[27];
assign s26_g13[21] = s27[21] ^ s27[27];
assign s26_g13[20] = s27[20] ^ s27[27];
assign s26_g13[19] = s27[19] ^ s27[27];
assign s26_g13[18] = s27[18] ^ s27[27];
assign s26_g13[17] = s27[17];
assign s26_g13[16] = s27[16] ^ s27[27];
assign s26_g13[15] = s27[15] ^ s27[27];
assign s26_g13[14] = s27[14];
assign s26_g13[13] = s27[13] ^ s27[27];
assign s26_g13[12] = s27[12] ^ s27[27];
assign s26_g13[11] = s27[11] ^ s27[27];
assign s26_g13[10] = s27[10];
assign s26_g13[9]  = s27[9];
assign s26_g13[8]  = s27[8];
assign s26_g13[7]  = s27[7];
assign s26_g13[6]  = s27[6];
assign s26_g13[5]  = s27[5];
assign s26_g13[4]  = s27[4];
assign s26_g13[3]  = s27[3];
assign s26_g13[2]  = s27[2];
assign s26_g13[1]  = s27[1];
assign s26_g13[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s26_g14[31] = s27[31];
assign s26_g14[30] = s27[30];
assign s26_g14[29] = s27[29];
assign s26_g14[28] = s27[28];
assign s26_g14[27] = 1'b0;
assign s26_g14[26] = s27[26];
assign s26_g14[25] = s27[25] ^ s27[27];
assign s26_g14[24] = s27[24];
assign s26_g14[23] = s27[23];
assign s26_g14[22] = s27[22];
assign s26_g14[21] = s27[21] ^ s27[27];
assign s26_g14[20] = s27[20];
assign s26_g14[19] = s27[19];
assign s26_g14[18] = s27[18] ^ s27[27];
assign s26_g14[17] = s27[17] ^ s27[27];
assign s26_g14[16] = s27[16] ^ s27[27];
assign s26_g14[15] = s27[15];
assign s26_g14[14] = s27[14];
assign s26_g14[13] = s27[13];
assign s26_g14[12] = s27[12];
assign s26_g14[11] = s27[11] ^ s27[27];
assign s26_g14[10] = s27[10];
assign s26_g14[9]  = s27[9];
assign s26_g14[8]  = s27[8];
assign s26_g14[7]  = s27[7];
assign s26_g14[6]  = s27[6];
assign s26_g14[5]  = s27[5];
assign s26_g14[4]  = s27[4];
assign s26_g14[3]  = s27[3];
assign s26_g14[2]  = s27[2];
assign s26_g14[1]  = s27[1];
assign s26_g14[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s26_g15[31] = s27[31];
assign s26_g15[30] = s27[30];
assign s26_g15[29] = s27[29];
assign s26_g15[28] = s27[28];
assign s26_g15[27] = 1'b0;
assign s26_g15[26] = s27[26] ^ s27[27];
assign s26_g15[25] = s27[25] ^ s27[27];
assign s26_g15[24] = s27[24] ^ s27[27];
assign s26_g15[23] = s27[23] ^ s27[27];
assign s26_g15[22] = s27[22];
assign s26_g15[21] = s27[21];
assign s26_g15[20] = s27[20];
assign s26_g15[19] = s27[19];
assign s26_g15[18] = s27[18];
assign s26_g15[17] = s27[17] ^ s27[27];
assign s26_g15[16] = s27[16] ^ s27[27];
assign s26_g15[15] = s27[15];
assign s26_g15[14] = s27[14] ^ s27[27];
assign s26_g15[13] = s27[13];
assign s26_g15[12] = s27[12];
assign s26_g15[11] = s27[11] ^ s27[27];
assign s26_g15[10] = s27[10];
assign s26_g15[9]  = s27[9];
assign s26_g15[8]  = s27[8];
assign s26_g15[7]  = s27[7];
assign s26_g15[6]  = s27[6];
assign s26_g15[5]  = s27[5];
assign s26_g15[4]  = s27[4];
assign s26_g15[3]  = s27[3];
assign s26_g15[2]  = s27[2];
assign s26_g15[1]  = s27[1];
assign s26_g15[0]  = s27[0];

///////////////////////////////////////////////////////////////////////////
// Stage 27 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s26 =
    (poly_sel == 4'd0)  ? s26_g0  :
    (poly_sel == 4'd1)  ? s26_g1  :
    (poly_sel == 4'd2)  ? s26_g2  :
    (poly_sel == 4'd3)  ? s26_g3  :
    (poly_sel == 4'd4)  ? s26_g4  :
    (poly_sel == 4'd5)  ? s26_g5  :
    (poly_sel == 4'd6)  ? s26_g6  :
    (poly_sel == 4'd7)  ? s26_g7  :
    (poly_sel == 4'd8)  ? s26_g8  :
    (poly_sel == 4'd9)  ? s26_g9  :
    (poly_sel == 4'd10) ? s26_g10 :
    (poly_sel == 4'd11) ? s26_g11 :
    (poly_sel == 4'd12) ? s26_g12 :
    (poly_sel == 4'd13) ? s26_g13 :
    (poly_sel == 4'd14) ? s26_g14 :
                          s26_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 26 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s25_g0;
wire [31:0] s25_g1;
wire [31:0] s25_g2;
wire [31:0] s25_g3;
wire [31:0] s25_g4;
wire [31:0] s25_g5;
wire [31:0] s25_g6;
wire [31:0] s25_g7;
wire [31:0] s25_g8;
wire [31:0] s25_g9;
wire [31:0] s25_g10;
wire [31:0] s25_g11;
wire [31:0] s25_g12;
wire [31:0] s25_g13;
wire [31:0] s25_g14;
wire [31:0] s25_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s25_g0[31] = s26[31];
assign s25_g0[30] = s26[30];
assign s25_g0[29] = s26[29];
assign s25_g0[28] = s26[28];
assign s25_g0[27] = s26[27];
assign s25_g0[26] = 1'b0;
assign s25_g0[25] = s26[25];
assign s25_g0[24] = s26[24];
assign s25_g0[23] = s26[23] ^ s26[26];
assign s25_g0[22] = s26[22] ^ s26[26];
assign s25_g0[21] = s26[21];
assign s25_g0[20] = s26[20] ^ s26[26];
assign s25_g0[19] = s26[19];
assign s25_g0[18] = s26[18] ^ s26[26];
assign s25_g0[17] = s26[17] ^ s26[26];
assign s25_g0[16] = s26[16] ^ s26[26];
assign s25_g0[15] = s26[15];
assign s25_g0[14] = s26[14];
assign s25_g0[13] = s26[13] ^ s26[26];
assign s25_g0[12] = s26[12];
assign s25_g0[11] = s26[11];
assign s25_g0[10] = s26[10] ^ s26[26];
assign s25_g0[9]  = s26[9];
assign s25_g0[8]  = s26[8];
assign s25_g0[7]  = s26[7];
assign s25_g0[6]  = s26[6];
assign s25_g0[5]  = s26[5];
assign s25_g0[4]  = s26[4];
assign s25_g0[3]  = s26[3];
assign s25_g0[2]  = s26[2];
assign s25_g0[1]  = s26[1];
assign s25_g0[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s25_g1[31] = s26[31];
assign s25_g1[30] = s26[30];
assign s25_g1[29] = s26[29];
assign s25_g1[28] = s26[28];
assign s25_g1[27] = s26[27];
assign s25_g1[26] = 1'b0;
assign s25_g1[25] = s26[25] ^ s26[26];
assign s25_g1[24] = s26[24];
assign s25_g1[23] = s26[23];
assign s25_g1[22] = s26[22] ^ s26[26];
assign s25_g1[21] = s26[21];
assign s25_g1[20] = s26[20] ^ s26[26];
assign s25_g1[19] = s26[19];
assign s25_g1[18] = s26[18] ^ s26[26];
assign s25_g1[17] = s26[17];
assign s25_g1[16] = s26[16];
assign s25_g1[15] = s26[15] ^ s26[26];
assign s25_g1[14] = s26[14];
assign s25_g1[13] = s26[13] ^ s26[26];
assign s25_g1[12] = s26[12];
assign s25_g1[11] = s26[11] ^ s26[26];
assign s25_g1[10] = s26[10] ^ s26[26];
assign s25_g1[9]  = s26[9];
assign s25_g1[8]  = s26[8];
assign s25_g1[7]  = s26[7];
assign s25_g1[6]  = s26[6];
assign s25_g1[5]  = s26[5];
assign s25_g1[4]  = s26[4];
assign s25_g1[3]  = s26[3];
assign s25_g1[2]  = s26[2];
assign s25_g1[1]  = s26[1];
assign s25_g1[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s25_g2[31] = s26[31];
assign s25_g2[30] = s26[30];
assign s25_g2[29] = s26[29];
assign s25_g2[28] = s26[28];
assign s25_g2[27] = s26[27];
assign s25_g2[26] = 1'b0;
assign s25_g2[25] = s26[25] ^ s26[26];
assign s25_g2[24] = s26[24] ^ s26[26];
assign s25_g2[23] = s26[23];
assign s25_g2[22] = s26[22] ^ s26[26];
assign s25_g2[21] = s26[21];
assign s25_g2[20] = s26[20] ^ s26[26];
assign s25_g2[19] = s26[19];
assign s25_g2[18] = s26[18];
assign s25_g2[17] = s26[17] ^ s26[26];
assign s25_g2[16] = s26[16];
assign s25_g2[15] = s26[15] ^ s26[26];
assign s25_g2[14] = s26[14] ^ s26[26];
assign s25_g2[13] = s26[13];
assign s25_g2[12] = s26[12];
assign s25_g2[11] = s26[11];
assign s25_g2[10] = s26[10] ^ s26[26];
assign s25_g2[9]  = s26[9];
assign s25_g2[8]  = s26[8];
assign s25_g2[7]  = s26[7];
assign s25_g2[6]  = s26[6];
assign s25_g2[5]  = s26[5];
assign s25_g2[4]  = s26[4];
assign s25_g2[3]  = s26[3];
assign s25_g2[2]  = s26[2];
assign s25_g2[1]  = s26[1];
assign s25_g2[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s25_g3[31] = s26[31];
assign s25_g3[30] = s26[30];
assign s25_g3[29] = s26[29];
assign s25_g3[28] = s26[28];
assign s25_g3[27] = s26[27];
assign s25_g3[26] = 1'b0;
assign s25_g3[25] = s26[25];
assign s25_g3[24] = s26[24] ^ s26[26];
assign s25_g3[23] = s26[23];
assign s25_g3[22] = s26[22];
assign s25_g3[21] = s26[21] ^ s26[26];
assign s25_g3[20] = s26[20];
assign s25_g3[19] = s26[19] ^ s26[26];
assign s25_g3[18] = s26[18];
assign s25_g3[17] = s26[17] ^ s26[26];
assign s25_g3[16] = s26[16];
assign s25_g3[15] = s26[15] ^ s26[26];
assign s25_g3[14] = s26[14] ^ s26[26];
assign s25_g3[13] = s26[13];
assign s25_g3[12] = s26[12] ^ s26[26];
assign s25_g3[11] = s26[11];
assign s25_g3[10] = s26[10] ^ s26[26];
assign s25_g3[9]  = s26[9];
assign s25_g3[8]  = s26[8];
assign s25_g3[7]  = s26[7];
assign s25_g3[6]  = s26[6];
assign s25_g3[5]  = s26[5];
assign s25_g3[4]  = s26[4];
assign s25_g3[3]  = s26[3];
assign s25_g3[2]  = s26[2];
assign s25_g3[1]  = s26[1];
assign s25_g3[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s25_g4[31] = s26[31];
assign s25_g4[30] = s26[30];
assign s25_g4[29] = s26[29];
assign s25_g4[28] = s26[28];
assign s25_g4[27] = s26[27];
assign s25_g4[26] = 1'b0;
assign s25_g4[25] = s26[25] ^ s26[26];
assign s25_g4[24] = s26[24];
assign s25_g4[23] = s26[23] ^ s26[26];
assign s25_g4[22] = s26[22];
assign s25_g4[21] = s26[21];
assign s25_g4[20] = s26[20];
assign s25_g4[19] = s26[19] ^ s26[26];
assign s25_g4[18] = s26[18];
assign s25_g4[17] = s26[17] ^ s26[26];
assign s25_g4[16] = s26[16];
assign s25_g4[15] = s26[15];
assign s25_g4[14] = s26[14] ^ s26[26];
assign s25_g4[13] = s26[13];
assign s25_g4[12] = s26[12];
assign s25_g4[11] = s26[11];
assign s25_g4[10] = s26[10] ^ s26[26];
assign s25_g4[9]  = s26[9];
assign s25_g4[8]  = s26[8];
assign s25_g4[7]  = s26[7];
assign s25_g4[6]  = s26[6];
assign s25_g4[5]  = s26[5];
assign s25_g4[4]  = s26[4];
assign s25_g4[3]  = s26[3];
assign s25_g4[2]  = s26[2];
assign s25_g4[1]  = s26[1];
assign s25_g4[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s25_g5[31] = s26[31];
assign s25_g5[30] = s26[30];
assign s25_g5[29] = s26[29];
assign s25_g5[28] = s26[28];
assign s25_g5[27] = s26[27];
assign s25_g5[26] = 1'b0;
assign s25_g5[25] = s26[25];
assign s25_g5[24] = s26[24] ^ s26[26];
assign s25_g5[23] = s26[23] ^ s26[26];
assign s25_g5[22] = s26[22] ^ s26[26];
assign s25_g5[21] = s26[21] ^ s26[26];
assign s25_g5[20] = s26[20] ^ s26[26];
assign s25_g5[19] = s26[19] ^ s26[26];
assign s25_g5[18] = s26[18];
assign s25_g5[17] = s26[17] ^ s26[26];
assign s25_g5[16] = s26[16] ^ s26[26];
assign s25_g5[15] = s26[15] ^ s26[26];
assign s25_g5[14] = s26[14];
assign s25_g5[13] = s26[13] ^ s26[26];
assign s25_g5[12] = s26[12] ^ s26[26];
assign s25_g5[11] = s26[11];
assign s25_g5[10] = s26[10] ^ s26[26];
assign s25_g5[9]  = s26[9];
assign s25_g5[8]  = s26[8];
assign s25_g5[7]  = s26[7];
assign s25_g5[6]  = s26[6];
assign s25_g5[5]  = s26[5];
assign s25_g5[4]  = s26[4];
assign s25_g5[3]  = s26[3];
assign s25_g5[2]  = s26[2];
assign s25_g5[1]  = s26[1];
assign s25_g5[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s25_g6[31] = s26[31];
assign s25_g6[30] = s26[30];
assign s25_g6[29] = s26[29];
assign s25_g6[28] = s26[28];
assign s25_g6[27] = s26[27];
assign s25_g6[26] = 1'b0;
assign s25_g6[25] = s26[25] ^ s26[26];
assign s25_g6[24] = s26[24];
assign s25_g6[23] = s26[23] ^ s26[26];
assign s25_g6[22] = s26[22];
assign s25_g6[21] = s26[21];
assign s25_g6[20] = s26[20];
assign s25_g6[19] = s26[19] ^ s26[26];
assign s25_g6[18] = s26[18] ^ s26[26];
assign s25_g6[17] = s26[17];
assign s25_g6[16] = s26[16];
assign s25_g6[15] = s26[15];
assign s25_g6[14] = s26[14] ^ s26[26];
assign s25_g6[13] = s26[13] ^ s26[26];
assign s25_g6[12] = s26[12];
assign s25_g6[11] = s26[11] ^ s26[26];
assign s25_g6[10] = s26[10] ^ s26[26];
assign s25_g6[9]  = s26[9];
assign s25_g6[8]  = s26[8];
assign s25_g6[7]  = s26[7];
assign s25_g6[6]  = s26[6];
assign s25_g6[5]  = s26[5];
assign s25_g6[4]  = s26[4];
assign s25_g6[3]  = s26[3];
assign s25_g6[2]  = s26[2];
assign s25_g6[1]  = s26[1];
assign s25_g6[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s25_g7[31] = s26[31];
assign s25_g7[30] = s26[30];
assign s25_g7[29] = s26[29];
assign s25_g7[28] = s26[28];
assign s25_g7[27] = s26[27];
assign s25_g7[26] = 1'b0;
assign s25_g7[25] = s26[25];
assign s25_g7[24] = s26[24] ^ s26[26];
assign s25_g7[23] = s26[23] ^ s26[26];
assign s25_g7[22] = s26[22] ^ s26[26];
assign s25_g7[21] = s26[21] ^ s26[26];
assign s25_g7[20] = s26[20] ^ s26[26];
assign s25_g7[19] = s26[19];
assign s25_g7[18] = s26[18];
assign s25_g7[17] = s26[17] ^ s26[26];
assign s25_g7[16] = s26[16];
assign s25_g7[15] = s26[15] ^ s26[26];
assign s25_g7[14] = s26[14];
assign s25_g7[13] = s26[13];
assign s25_g7[12] = s26[12];
assign s25_g7[11] = s26[11];
assign s25_g7[10] = s26[10] ^ s26[26];
assign s25_g7[9]  = s26[9];
assign s25_g7[8]  = s26[8];
assign s25_g7[7]  = s26[7];
assign s25_g7[6]  = s26[6];
assign s25_g7[5]  = s26[5];
assign s25_g7[4]  = s26[4];
assign s25_g7[3]  = s26[3];
assign s25_g7[2]  = s26[2];
assign s25_g7[1]  = s26[1];
assign s25_g7[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s25_g8[31] = s26[31];
assign s25_g8[30] = s26[30];
assign s25_g8[29] = s26[29];
assign s25_g8[28] = s26[28];
assign s25_g8[27] = s26[27];
assign s25_g8[26] = 1'b0;
assign s25_g8[25] = s26[25] ^ s26[26];
assign s25_g8[24] = s26[24] ^ s26[26];
assign s25_g8[23] = s26[23];
assign s25_g8[22] = s26[22];
assign s25_g8[21] = s26[21];
assign s25_g8[20] = s26[20] ^ s26[26];
assign s25_g8[19] = s26[19];
assign s25_g8[18] = s26[18] ^ s26[26];
assign s25_g8[17] = s26[17];
assign s25_g8[16] = s26[16] ^ s26[26];
assign s25_g8[15] = s26[15];
assign s25_g8[14] = s26[14] ^ s26[26];
assign s25_g8[13] = s26[13];
assign s25_g8[12] = s26[12];
assign s25_g8[11] = s26[11] ^ s26[26];
assign s25_g8[10] = s26[10] ^ s26[26];
assign s25_g8[9]  = s26[9];
assign s25_g8[8]  = s26[8];
assign s25_g8[7]  = s26[7];
assign s25_g8[6]  = s26[6];
assign s25_g8[5]  = s26[5];
assign s25_g8[4]  = s26[4];
assign s25_g8[3]  = s26[3];
assign s25_g8[2]  = s26[2];
assign s25_g8[1]  = s26[1];
assign s25_g8[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s25_g9[31] = s26[31];
assign s25_g9[30] = s26[30];
assign s25_g9[29] = s26[29];
assign s25_g9[28] = s26[28];
assign s25_g9[27] = s26[27];
assign s25_g9[26] = 1'b0;
assign s25_g9[25] = s26[25];
assign s25_g9[24] = s26[24] ^ s26[26];
assign s25_g9[23] = s26[23] ^ s26[26];
assign s25_g9[22] = s26[22] ^ s26[26];
assign s25_g9[21] = s26[21] ^ s26[26];
assign s25_g9[20] = s26[20] ^ s26[26];
assign s25_g9[19] = s26[19];
assign s25_g9[18] = s26[18] ^ s26[26];
assign s25_g9[17] = s26[17] ^ s26[26];
assign s25_g9[16] = s26[16] ^ s26[26];
assign s25_g9[15] = s26[15];
assign s25_g9[14] = s26[14];
assign s25_g9[13] = s26[13];
assign s25_g9[12] = s26[12] ^ s26[26];
assign s25_g9[11] = s26[11];
assign s25_g9[10] = s26[10] ^ s26[26];
assign s25_g9[9]  = s26[9];
assign s25_g9[8]  = s26[8];
assign s25_g9[7]  = s26[7];
assign s25_g9[6]  = s26[6];
assign s25_g9[5]  = s26[5];
assign s25_g9[4]  = s26[4];
assign s25_g9[3]  = s26[3];
assign s25_g9[2]  = s26[2];
assign s25_g9[1]  = s26[1];
assign s25_g9[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s25_g10[31] = s26[31];
assign s25_g10[30] = s26[30];
assign s25_g10[29] = s26[29];
assign s25_g10[28] = s26[28];
assign s25_g10[27] = s26[27];
assign s25_g10[26] = 1'b0;
assign s25_g10[25] = s26[25];
assign s25_g10[24] = s26[24];
assign s25_g10[23] = s26[23];
assign s25_g10[22] = s26[22];
assign s25_g10[21] = s26[21] ^ s26[26];
assign s25_g10[20] = s26[20] ^ s26[26];
assign s25_g10[19] = s26[19];
assign s25_g10[18] = s26[18] ^ s26[26];
assign s25_g10[17] = s26[17] ^ s26[26];
assign s25_g10[16] = s26[16];
assign s25_g10[15] = s26[15];
assign s25_g10[14] = s26[14];
assign s25_g10[13] = s26[13];
assign s25_g10[12] = s26[12];
assign s25_g10[11] = s26[11] ^ s26[26];
assign s25_g10[10] = s26[10] ^ s26[26];
assign s25_g10[9]  = s26[9];
assign s25_g10[8]  = s26[8];
assign s25_g10[7]  = s26[7];
assign s25_g10[6]  = s26[6];
assign s25_g10[5]  = s26[5];
assign s25_g10[4]  = s26[4];
assign s25_g10[3]  = s26[3];
assign s25_g10[2]  = s26[2];
assign s25_g10[1]  = s26[1];
assign s25_g10[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s25_g11[31] = s26[31];
assign s25_g11[30] = s26[30];
assign s25_g11[29] = s26[29];
assign s25_g11[28] = s26[28];
assign s25_g11[27] = s26[27];
assign s25_g11[26] = 1'b0;
assign s25_g11[25] = s26[25] ^ s26[26];
assign s25_g11[24] = s26[24];
assign s25_g11[23] = s26[23] ^ s26[26];
assign s25_g11[22] = s26[22] ^ s26[26];
assign s25_g11[21] = s26[21];
assign s25_g11[20] = s26[20];
assign s25_g11[19] = s26[19] ^ s26[26];
assign s25_g11[18] = s26[18];
assign s25_g11[17] = s26[17] ^ s26[26];
assign s25_g11[16] = s26[16] ^ s26[26];
assign s25_g11[15] = s26[15] ^ s26[26];
assign s25_g11[14] = s26[14];
assign s25_g11[13] = s26[13] ^ s26[26];
assign s25_g11[12] = s26[12];
assign s25_g11[11] = s26[11] ^ s26[26];
assign s25_g11[10] = s26[10] ^ s26[26];
assign s25_g11[9]  = s26[9];
assign s25_g11[8]  = s26[8];
assign s25_g11[7]  = s26[7];
assign s25_g11[6]  = s26[6];
assign s25_g11[5]  = s26[5];
assign s25_g11[4]  = s26[4];
assign s25_g11[3]  = s26[3];
assign s25_g11[2]  = s26[2];
assign s25_g11[1]  = s26[1];
assign s25_g11[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s25_g12[31] = s26[31];
assign s25_g12[30] = s26[30];
assign s25_g12[29] = s26[29];
assign s25_g12[28] = s26[28];
assign s25_g12[27] = s26[27];
assign s25_g12[26] = 1'b0;
assign s25_g12[25] = s26[25] ^ s26[26];
assign s25_g12[24] = s26[24] ^ s26[26];
assign s25_g12[23] = s26[23];
assign s25_g12[22] = s26[22] ^ s26[26];
assign s25_g12[21] = s26[21];
assign s25_g12[20] = s26[20] ^ s26[26];
assign s25_g12[19] = s26[19];
assign s25_g12[18] = s26[18] ^ s26[26];
assign s25_g12[17] = s26[17];
assign s25_g12[16] = s26[16];
assign s25_g12[15] = s26[15] ^ s26[26];
assign s25_g12[14] = s26[14];
assign s25_g12[13] = s26[13] ^ s26[26];
assign s25_g12[12] = s26[12] ^ s26[26];
assign s25_g12[11] = s26[11] ^ s26[26];
assign s25_g12[10] = s26[10] ^ s26[26];
assign s25_g12[9]  = s26[9];
assign s25_g12[8]  = s26[8];
assign s25_g12[7]  = s26[7];
assign s25_g12[6]  = s26[6];
assign s25_g12[5]  = s26[5];
assign s25_g12[4]  = s26[4];
assign s25_g12[3]  = s26[3];
assign s25_g12[2]  = s26[2];
assign s25_g12[1]  = s26[1];
assign s25_g12[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s25_g13[31] = s26[31];
assign s25_g13[30] = s26[30];
assign s25_g13[29] = s26[29];
assign s25_g13[28] = s26[28];
assign s25_g13[27] = s26[27];
assign s25_g13[26] = 1'b0;
assign s25_g13[25] = s26[25] ^ s26[26];
assign s25_g13[24] = s26[24];
assign s25_g13[23] = s26[23];
assign s25_g13[22] = s26[22] ^ s26[26];
assign s25_g13[21] = s26[21] ^ s26[26];
assign s25_g13[20] = s26[20] ^ s26[26];
assign s25_g13[19] = s26[19] ^ s26[26];
assign s25_g13[18] = s26[18] ^ s26[26];
assign s25_g13[17] = s26[17] ^ s26[26];
assign s25_g13[16] = s26[16];
assign s25_g13[15] = s26[15] ^ s26[26];
assign s25_g13[14] = s26[14] ^ s26[26];
assign s25_g13[13] = s26[13];
assign s25_g13[12] = s26[12] ^ s26[26];
assign s25_g13[11] = s26[11] ^ s26[26];
assign s25_g13[10] = s26[10] ^ s26[26];
assign s25_g13[9]  = s26[9];
assign s25_g13[8]  = s26[8];
assign s25_g13[7]  = s26[7];
assign s25_g13[6]  = s26[6];
assign s25_g13[5]  = s26[5];
assign s25_g13[4]  = s26[4];
assign s25_g13[3]  = s26[3];
assign s25_g13[2]  = s26[2];
assign s25_g13[1]  = s26[1];
assign s25_g13[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s25_g14[31] = s26[31];
assign s25_g14[30] = s26[30];
assign s25_g14[29] = s26[29];
assign s25_g14[28] = s26[28];
assign s25_g14[27] = s26[27];
assign s25_g14[26] = 1'b0;
assign s25_g14[25] = s26[25];
assign s25_g14[24] = s26[24] ^ s26[26];
assign s25_g14[23] = s26[23];
assign s25_g14[22] = s26[22];
assign s25_g14[21] = s26[21];
assign s25_g14[20] = s26[20] ^ s26[26];
assign s25_g14[19] = s26[19];
assign s25_g14[18] = s26[18];
assign s25_g14[17] = s26[17] ^ s26[26];
assign s25_g14[16] = s26[16] ^ s26[26];
assign s25_g14[15] = s26[15] ^ s26[26];
assign s25_g14[14] = s26[14];
assign s25_g14[13] = s26[13];
assign s25_g14[12] = s26[12];
assign s25_g14[11] = s26[11];
assign s25_g14[10] = s26[10] ^ s26[26];
assign s25_g14[9]  = s26[9];
assign s25_g14[8]  = s26[8];
assign s25_g14[7]  = s26[7];
assign s25_g14[6]  = s26[6];
assign s25_g14[5]  = s26[5];
assign s25_g14[4]  = s26[4];
assign s25_g14[3]  = s26[3];
assign s25_g14[2]  = s26[2];
assign s25_g14[1]  = s26[1];
assign s25_g14[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s25_g15[31] = s26[31];
assign s25_g15[30] = s26[30];
assign s25_g15[29] = s26[29];
assign s25_g15[28] = s26[28];
assign s25_g15[27] = s26[27];
assign s25_g15[26] = 1'b0;
assign s25_g15[25] = s26[25] ^ s26[26];
assign s25_g15[24] = s26[24] ^ s26[26];
assign s25_g15[23] = s26[23] ^ s26[26];
assign s25_g15[22] = s26[22] ^ s26[26];
assign s25_g15[21] = s26[21];
assign s25_g15[20] = s26[20];
assign s25_g15[19] = s26[19];
assign s25_g15[18] = s26[18];
assign s25_g15[17] = s26[17];
assign s25_g15[16] = s26[16] ^ s26[26];
assign s25_g15[15] = s26[15] ^ s26[26];
assign s25_g15[14] = s26[14];
assign s25_g15[13] = s26[13] ^ s26[26];
assign s25_g15[12] = s26[12];
assign s25_g15[11] = s26[11];
assign s25_g15[10] = s26[10] ^ s26[26];
assign s25_g15[9]  = s26[9];
assign s25_g15[8]  = s26[8];
assign s25_g15[7]  = s26[7];
assign s25_g15[6]  = s26[6];
assign s25_g15[5]  = s26[5];
assign s25_g15[4]  = s26[4];
assign s25_g15[3]  = s26[3];
assign s25_g15[2]  = s26[2];
assign s25_g15[1]  = s26[1];
assign s25_g15[0]  = s26[0];

///////////////////////////////////////////////////////////////////////////
// Stage 26 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s25 =
    (poly_sel == 4'd0)  ? s25_g0  :
    (poly_sel == 4'd1)  ? s25_g1  :
    (poly_sel == 4'd2)  ? s25_g2  :
    (poly_sel == 4'd3)  ? s25_g3  :
    (poly_sel == 4'd4)  ? s25_g4  :
    (poly_sel == 4'd5)  ? s25_g5  :
    (poly_sel == 4'd6)  ? s25_g6  :
    (poly_sel == 4'd7)  ? s25_g7  :
    (poly_sel == 4'd8)  ? s25_g8  :
    (poly_sel == 4'd9)  ? s25_g9  :
    (poly_sel == 4'd10) ? s25_g10 :
    (poly_sel == 4'd11) ? s25_g11 :
    (poly_sel == 4'd12) ? s25_g12 :
    (poly_sel == 4'd13) ? s25_g13 :
    (poly_sel == 4'd14) ? s25_g14 :
                          s25_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 25 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s24_g0;
wire [31:0] s24_g1;
wire [31:0] s24_g2;
wire [31:0] s24_g3;
wire [31:0] s24_g4;
wire [31:0] s24_g5;
wire [31:0] s24_g6;
wire [31:0] s24_g7;
wire [31:0] s24_g8;
wire [31:0] s24_g9;
wire [31:0] s24_g10;
wire [31:0] s24_g11;
wire [31:0] s24_g12;
wire [31:0] s24_g13;
wire [31:0] s24_g14;
wire [31:0] s24_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s24_g0[31] = s25[31];
assign s24_g0[30] = s25[30];
assign s24_g0[29] = s25[29];
assign s24_g0[28] = s25[28];
assign s24_g0[27] = s25[27];
assign s24_g0[26] = s25[26];
assign s24_g0[25] = 1'b0;
assign s24_g0[24] = s25[24];
assign s24_g0[23] = s25[23];
assign s24_g0[22] = s25[22] ^ s25[25];
assign s24_g0[21] = s25[21] ^ s25[25];
assign s24_g0[20] = s25[20];
assign s24_g0[19] = s25[19] ^ s25[25];
assign s24_g0[18] = s25[18];
assign s24_g0[17] = s25[17] ^ s25[25];
assign s24_g0[16] = s25[16] ^ s25[25];
assign s24_g0[15] = s25[15] ^ s25[25];
assign s24_g0[14] = s25[14];
assign s24_g0[13] = s25[13];
assign s24_g0[12] = s25[12] ^ s25[25];
assign s24_g0[11] = s25[11];
assign s24_g0[10] = s25[10];
assign s24_g0[9]  = s25[9]  ^ s25[25];
assign s24_g0[8]  = s25[8];
assign s24_g0[7]  = s25[7];
assign s24_g0[6]  = s25[6];
assign s24_g0[5]  = s25[5];
assign s24_g0[4]  = s25[4];
assign s24_g0[3]  = s25[3];
assign s24_g0[2]  = s25[2];
assign s24_g0[1]  = s25[1];
assign s24_g0[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s24_g1[31] = s25[31];
assign s24_g1[30] = s25[30];
assign s24_g1[29] = s25[29];
assign s24_g1[28] = s25[28];
assign s24_g1[27] = s25[27];
assign s24_g1[26] = s25[26];
assign s24_g1[25] = 1'b0;
assign s24_g1[24] = s25[24] ^ s25[25];
assign s24_g1[23] = s25[23];
assign s24_g1[22] = s25[22];
assign s24_g1[21] = s25[21] ^ s25[25];
assign s24_g1[20] = s25[20];
assign s24_g1[19] = s25[19] ^ s25[25];
assign s24_g1[18] = s25[18];
assign s24_g1[17] = s25[17] ^ s25[25];
assign s24_g1[16] = s25[16];
assign s24_g1[15] = s25[15];
assign s24_g1[14] = s25[14] ^ s25[25];
assign s24_g1[13] = s25[13];
assign s24_g1[12] = s25[12] ^ s25[25];
assign s24_g1[11] = s25[11];
assign s24_g1[10] = s25[10] ^ s25[25];
assign s24_g1[9]  = s25[9]  ^ s25[25];
assign s24_g1[8]  = s25[8];
assign s24_g1[7]  = s25[7];
assign s24_g1[6]  = s25[6];
assign s24_g1[5]  = s25[5];
assign s24_g1[4]  = s25[4];
assign s24_g1[3]  = s25[3];
assign s24_g1[2]  = s25[2];
assign s24_g1[1]  = s25[1];
assign s24_g1[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s24_g2[31] = s25[31];
assign s24_g2[30] = s25[30];
assign s24_g2[29] = s25[29];
assign s24_g2[28] = s25[28];
assign s24_g2[27] = s25[27];
assign s24_g2[26] = s25[26];
assign s24_g2[25] = 1'b0;
assign s24_g2[24] = s25[24] ^ s25[25];
assign s24_g2[23] = s25[23] ^ s25[25];
assign s24_g2[22] = s25[22];
assign s24_g2[21] = s25[21] ^ s25[25];
assign s24_g2[20] = s25[20];
assign s24_g2[19] = s25[19] ^ s25[25];
assign s24_g2[18] = s25[18];
assign s24_g2[17] = s25[17];
assign s24_g2[16] = s25[16] ^ s25[25];
assign s24_g2[15] = s25[15];
assign s24_g2[14] = s25[14] ^ s25[25];
assign s24_g2[13] = s25[13] ^ s25[25];
assign s24_g2[12] = s25[12];
assign s24_g2[11] = s25[11];
assign s24_g2[10] = s25[10];
assign s24_g2[9]  = s25[9]  ^ s25[25];
assign s24_g2[8]  = s25[8];
assign s24_g2[7]  = s25[7];
assign s24_g2[6]  = s25[6];
assign s24_g2[5]  = s25[5];
assign s24_g2[4]  = s25[4];
assign s24_g2[3]  = s25[3];
assign s24_g2[2]  = s25[2];
assign s24_g2[1]  = s25[1];
assign s24_g2[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s24_g3[31] = s25[31];
assign s24_g3[30] = s25[30];
assign s24_g3[29] = s25[29];
assign s24_g3[28] = s25[28];
assign s24_g3[27] = s25[27];
assign s24_g3[26] = s25[26];
assign s24_g3[25] = 1'b0;
assign s24_g3[24] = s25[24];
assign s24_g3[23] = s25[23] ^ s25[25];
assign s24_g3[22] = s25[22];
assign s24_g3[21] = s25[21];
assign s24_g3[20] = s25[20] ^ s25[25];
assign s24_g3[19] = s25[19];
assign s24_g3[18] = s25[18] ^ s25[25];
assign s24_g3[17] = s25[17];
assign s24_g3[16] = s25[16] ^ s25[25];
assign s24_g3[15] = s25[15];
assign s24_g3[14] = s25[14] ^ s25[25];
assign s24_g3[13] = s25[13] ^ s25[25];
assign s24_g3[12] = s25[12];
assign s24_g3[11] = s25[11] ^ s25[25];
assign s24_g3[10] = s25[10];
assign s24_g3[9]  = s25[9]  ^ s25[25];
assign s24_g3[8]  = s25[8];
assign s24_g3[7]  = s25[7];
assign s24_g3[6]  = s25[6];
assign s24_g3[5]  = s25[5];
assign s24_g3[4]  = s25[4];
assign s24_g3[3]  = s25[3];
assign s24_g3[2]  = s25[2];
assign s24_g3[1]  = s25[1];
assign s24_g3[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s24_g4[31] = s25[31];
assign s24_g4[30] = s25[30];
assign s24_g4[29] = s25[29];
assign s24_g4[28] = s25[28];
assign s24_g4[27] = s25[27];
assign s24_g4[26] = s25[26];
assign s24_g4[25] = 1'b0;
assign s24_g4[24] = s25[24] ^ s25[25];
assign s24_g4[23] = s25[23];
assign s24_g4[22] = s25[22] ^ s25[25];
assign s24_g4[21] = s25[21];
assign s24_g4[20] = s25[20];
assign s24_g4[19] = s25[19];
assign s24_g4[18] = s25[18] ^ s25[25];
assign s24_g4[17] = s25[17];
assign s24_g4[16] = s25[16] ^ s25[25];
assign s24_g4[15] = s25[15];
assign s24_g4[14] = s25[14];
assign s24_g4[13] = s25[13] ^ s25[25];
assign s24_g4[12] = s25[12];
assign s24_g4[11] = s25[11];
assign s24_g4[10] = s25[10];
assign s24_g4[9]  = s25[9]  ^ s25[25];
assign s24_g4[8]  = s25[8];
assign s24_g4[7]  = s25[7];
assign s24_g4[6]  = s25[6];
assign s24_g4[5]  = s25[5];
assign s24_g4[4]  = s25[4];
assign s24_g4[3]  = s25[3];
assign s24_g4[2]  = s25[2];
assign s24_g4[1]  = s25[1];
assign s24_g4[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s24_g5[31] = s25[31];
assign s24_g5[30] = s25[30];
assign s24_g5[29] = s25[29];
assign s24_g5[28] = s25[28];
assign s24_g5[27] = s25[27];
assign s24_g5[26] = s25[26];
assign s24_g5[25] = 1'b0;
assign s24_g5[24] = s25[24];
assign s24_g5[23] = s25[23] ^ s25[25];
assign s24_g5[22] = s25[22] ^ s25[25];
assign s24_g5[21] = s25[21] ^ s25[25];
assign s24_g5[20] = s25[20] ^ s25[25];
assign s24_g5[19] = s25[19] ^ s25[25];
assign s24_g5[18] = s25[18] ^ s25[25];
assign s24_g5[17] = s25[17];
assign s24_g5[16] = s25[16] ^ s25[25];
assign s24_g5[15] = s25[15] ^ s25[25];
assign s24_g5[14] = s25[14] ^ s25[25];
assign s24_g5[13] = s25[13];
assign s24_g5[12] = s25[12] ^ s25[25];
assign s24_g5[11] = s25[11] ^ s25[25];
assign s24_g5[10] = s25[10];
assign s24_g5[9]  = s25[9]  ^ s25[25];
assign s24_g5[8]  = s25[8];
assign s24_g5[7]  = s25[7];
assign s24_g5[6]  = s25[6];
assign s24_g5[5]  = s25[5];
assign s24_g5[4]  = s25[4];
assign s24_g5[3]  = s25[3];
assign s24_g5[2]  = s25[2];
assign s24_g5[1]  = s25[1];
assign s24_g5[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s24_g6[31] = s25[31];
assign s24_g6[30] = s25[30];
assign s24_g6[29] = s25[29];
assign s24_g6[28] = s25[28];
assign s24_g6[27] = s25[27];
assign s24_g6[26] = s25[26];
assign s24_g6[25] = 1'b0;
assign s24_g6[24] = s25[24] ^ s25[25];
assign s24_g6[23] = s25[23];
assign s24_g6[22] = s25[22] ^ s25[25];
assign s24_g6[21] = s25[21];
assign s24_g6[20] = s25[20];
assign s24_g6[19] = s25[19];
assign s24_g6[18] = s25[18] ^ s25[25];
assign s24_g6[17] = s25[17] ^ s25[25];
assign s24_g6[16] = s25[16];
assign s24_g6[15] = s25[15];
assign s24_g6[14] = s25[14];
assign s24_g6[13] = s25[13] ^ s25[25];
assign s24_g6[12] = s25[12] ^ s25[25];
assign s24_g6[11] = s25[11];
assign s24_g6[10] = s25[10] ^ s25[25];
assign s24_g6[9]  = s25[9]  ^ s25[25];
assign s24_g6[8]  = s25[8];
assign s24_g6[7]  = s25[7];
assign s24_g6[6]  = s25[6];
assign s24_g6[5]  = s25[5];
assign s24_g6[4]  = s25[4];
assign s24_g6[3]  = s25[3];
assign s24_g6[2]  = s25[2];
assign s24_g6[1]  = s25[1];
assign s24_g6[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s24_g7[31] = s25[31];
assign s24_g7[30] = s25[30];
assign s24_g7[29] = s25[29];
assign s24_g7[28] = s25[28];
assign s24_g7[27] = s25[27];
assign s24_g7[26] = s25[26];
assign s24_g7[25] = 1'b0;
assign s24_g7[24] = s25[24];
assign s24_g7[23] = s25[23] ^ s25[25];
assign s24_g7[22] = s25[22] ^ s25[25];
assign s24_g7[21] = s25[21] ^ s25[25];
assign s24_g7[20] = s25[20] ^ s25[25];
assign s24_g7[19] = s25[19] ^ s25[25];
assign s24_g7[18] = s25[18];
assign s24_g7[17] = s25[17];
assign s24_g7[16] = s25[16] ^ s25[25];
assign s24_g7[15] = s25[15];
assign s24_g7[14] = s25[14] ^ s25[25];
assign s24_g7[13] = s25[13];
assign s24_g7[12] = s25[12];
assign s24_g7[11] = s25[11];
assign s24_g7[10] = s25[10];
assign s24_g7[9]  = s25[9]  ^ s25[25];
assign s24_g7[8]  = s25[8];
assign s24_g7[7]  = s25[7];
assign s24_g7[6]  = s25[6];
assign s24_g7[5]  = s25[5];
assign s24_g7[4]  = s25[4];
assign s24_g7[3]  = s25[3];
assign s24_g7[2]  = s25[2];
assign s24_g7[1]  = s25[1];
assign s24_g7[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s24_g8[31] = s25[31];
assign s24_g8[30] = s25[30];
assign s24_g8[29] = s25[29];
assign s24_g8[28] = s25[28];
assign s24_g8[27] = s25[27];
assign s24_g8[26] = s25[26];
assign s24_g8[25] = 1'b0;
assign s24_g8[24] = s25[24] ^ s25[25];
assign s24_g8[23] = s25[23] ^ s25[25];
assign s24_g8[22] = s25[22];
assign s24_g8[21] = s25[21];
assign s24_g8[20] = s25[20];
assign s24_g8[19] = s25[19] ^ s25[25];
assign s24_g8[18] = s25[18];
assign s24_g8[17] = s25[17] ^ s25[25];
assign s24_g8[16] = s25[16];
assign s24_g8[15] = s25[15] ^ s25[25];
assign s24_g8[14] = s25[14];
assign s24_g8[13] = s25[13] ^ s25[25];
assign s24_g8[12] = s25[12];
assign s24_g8[11] = s25[11];
assign s24_g8[10] = s25[10] ^ s25[25];
assign s24_g8[9]  = s25[9]  ^ s25[25];
assign s24_g8[8]  = s25[8];
assign s24_g8[7]  = s25[7];
assign s24_g8[6]  = s25[6];
assign s24_g8[5]  = s25[5];
assign s24_g8[4]  = s25[4];
assign s24_g8[3]  = s25[3];
assign s24_g8[2]  = s25[2];
assign s24_g8[1]  = s25[1];
assign s24_g8[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s24_g9[31] = s25[31];
assign s24_g9[30] = s25[30];
assign s24_g9[29] = s25[29];
assign s24_g9[28] = s25[28];
assign s24_g9[27] = s25[27];
assign s24_g9[26] = s25[26];
assign s24_g9[25] = 1'b0;
assign s24_g9[24] = s25[24];
assign s24_g9[23] = s25[23] ^ s25[25];
assign s24_g9[22] = s25[22] ^ s25[25];
assign s24_g9[21] = s25[21] ^ s25[25];
assign s24_g9[20] = s25[20] ^ s25[25];
assign s24_g9[19] = s25[19] ^ s25[25];
assign s24_g9[18] = s25[18];
assign s24_g9[17] = s25[17] ^ s25[25];
assign s24_g9[16] = s25[16] ^ s25[25];
assign s24_g9[15] = s25[15] ^ s25[25];
assign s24_g9[14] = s25[14];
assign s24_g9[13] = s25[13];
assign s24_g9[12] = s25[12];
assign s24_g9[11] = s25[11] ^ s25[25];
assign s24_g9[10] = s25[10];
assign s24_g9[9]  = s25[9]  ^ s25[25];
assign s24_g9[8]  = s25[8];
assign s24_g9[7]  = s25[7];
assign s24_g9[6]  = s25[6];
assign s24_g9[5]  = s25[5];
assign s24_g9[4]  = s25[4];
assign s24_g9[3]  = s25[3];
assign s24_g9[2]  = s25[2];
assign s24_g9[1]  = s25[1];
assign s24_g9[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s24_g10[31] = s25[31];
assign s24_g10[30] = s25[30];
assign s24_g10[29] = s25[29];
assign s24_g10[28] = s25[28];
assign s24_g10[27] = s25[27];
assign s24_g10[26] = s25[26];
assign s24_g10[25] = 1'b0;
assign s24_g10[24] = s25[24];
assign s24_g10[23] = s25[23];
assign s24_g10[22] = s25[22];
assign s24_g10[21] = s25[21];
assign s24_g10[20] = s25[20] ^ s25[25];
assign s24_g10[19] = s25[19] ^ s25[25];
assign s24_g10[18] = s25[18];
assign s24_g10[17] = s25[17] ^ s25[25];
assign s24_g10[16] = s25[16] ^ s25[25];
assign s24_g10[15] = s25[15];
assign s24_g10[14] = s25[14];
assign s24_g10[13] = s25[13];
assign s24_g10[12] = s25[12];
assign s24_g10[11] = s25[11];
assign s24_g10[10] = s25[10] ^ s25[25];
assign s24_g10[9]  = s25[9]  ^ s25[25];
assign s24_g10[8]  = s25[8];
assign s24_g10[7]  = s25[7];
assign s24_g10[6]  = s25[6];
assign s24_g10[5]  = s25[5];
assign s24_g10[4]  = s25[4];
assign s24_g10[3]  = s25[3];
assign s24_g10[2]  = s25[2];
assign s24_g10[1]  = s25[1];
assign s24_g10[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s24_g11[31] = s25[31];
assign s24_g11[30] = s25[30];
assign s24_g11[29] = s25[29];
assign s24_g11[28] = s25[28];
assign s24_g11[27] = s25[27];
assign s24_g11[26] = s25[26];
assign s24_g11[25] = 1'b0;
assign s24_g11[24] = s25[24] ^ s25[25];
assign s24_g11[23] = s25[23];
assign s24_g11[22] = s25[22] ^ s25[25];
assign s24_g11[21] = s25[21] ^ s25[25];
assign s24_g11[20] = s25[20];
assign s24_g11[19] = s25[19];
assign s24_g11[18] = s25[18] ^ s25[25];
assign s24_g11[17] = s25[17];
assign s24_g11[16] = s25[16] ^ s25[25];
assign s24_g11[15] = s25[15] ^ s25[25];
assign s24_g11[14] = s25[14] ^ s25[25];
assign s24_g11[13] = s25[13];
assign s24_g11[12] = s25[12] ^ s25[25];
assign s24_g11[11] = s25[11];
assign s24_g11[10] = s25[10] ^ s25[25];
assign s24_g11[9]  = s25[9]  ^ s25[25];
assign s24_g11[8]  = s25[8];
assign s24_g11[7]  = s25[7];
assign s24_g11[6]  = s25[6];
assign s24_g11[5]  = s25[5];
assign s24_g11[4]  = s25[4];
assign s24_g11[3]  = s25[3];
assign s24_g11[2]  = s25[2];
assign s24_g11[1]  = s25[1];
assign s24_g11[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s24_g12[31] = s25[31];
assign s24_g12[30] = s25[30];
assign s24_g12[29] = s25[29];
assign s24_g12[28] = s25[28];
assign s24_g12[27] = s25[27];
assign s24_g12[26] = s25[26];
assign s24_g12[25] = 1'b0;
assign s24_g12[24] = s25[24] ^ s25[25];
assign s24_g12[23] = s25[23] ^ s25[25];
assign s24_g12[22] = s25[22];
assign s24_g12[21] = s25[21] ^ s25[25];
assign s24_g12[20] = s25[20];
assign s24_g12[19] = s25[19] ^ s25[25];
assign s24_g12[18] = s25[18];
assign s24_g12[17] = s25[17] ^ s25[25];
assign s24_g12[16] = s25[16];
assign s24_g12[15] = s25[15];
assign s24_g12[14] = s25[14] ^ s25[25];
assign s24_g12[13] = s25[13];
assign s24_g12[12] = s25[12] ^ s25[25];
assign s24_g12[11] = s25[11] ^ s25[25];
assign s24_g12[10] = s25[10] ^ s25[25];
assign s24_g12[9]  = s25[9]  ^ s25[25];
assign s24_g12[8]  = s25[8];
assign s24_g12[7]  = s25[7];
assign s24_g12[6]  = s25[6];
assign s24_g12[5]  = s25[5];
assign s24_g12[4]  = s25[4];
assign s24_g12[3]  = s25[3];
assign s24_g12[2]  = s25[2];
assign s24_g12[1]  = s25[1];
assign s24_g12[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s24_g13[31] = s25[31];
assign s24_g13[30] = s25[30];
assign s24_g13[29] = s25[29];
assign s24_g13[28] = s25[28];
assign s24_g13[27] = s25[27];
assign s24_g13[26] = s25[26];
assign s24_g13[25] = 1'b0;
assign s24_g13[24] = s25[24] ^ s25[25];
assign s24_g13[23] = s25[23];
assign s24_g13[22] = s25[22];
assign s24_g13[21] = s25[21] ^ s25[25];
assign s24_g13[20] = s25[20] ^ s25[25];
assign s24_g13[19] = s25[19] ^ s25[25];
assign s24_g13[18] = s25[18] ^ s25[25];
assign s24_g13[17] = s25[17] ^ s25[25];
assign s24_g13[16] = s25[16] ^ s25[25];
assign s24_g13[15] = s25[15];
assign s24_g13[14] = s25[14] ^ s25[25];
assign s24_g13[13] = s25[13] ^ s25[25];
assign s24_g13[12] = s25[12];
assign s24_g13[11] = s25[11] ^ s25[25];
assign s24_g13[10] = s25[10] ^ s25[25];
assign s24_g13[9]  = s25[9]  ^ s25[25];
assign s24_g13[8]  = s25[8];
assign s24_g13[7]  = s25[7];
assign s24_g13[6]  = s25[6];
assign s24_g13[5]  = s25[5];
assign s24_g13[4]  = s25[4];
assign s24_g13[3]  = s25[3];
assign s24_g13[2]  = s25[2];
assign s24_g13[1]  = s25[1];
assign s24_g13[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s24_g14[31] = s25[31];
assign s24_g14[30] = s25[30];
assign s24_g14[29] = s25[29];
assign s24_g14[28] = s25[28];
assign s24_g14[27] = s25[27];
assign s24_g14[26] = s25[26];
assign s24_g14[25] = 1'b0;
assign s24_g14[24] = s25[24];
assign s24_g14[23] = s25[23] ^ s25[25];
assign s24_g14[22] = s25[22];
assign s24_g14[21] = s25[21];
assign s24_g14[20] = s25[20];
assign s24_g14[19] = s25[19] ^ s25[25];
assign s24_g14[18] = s25[18];
assign s24_g14[17] = s25[17];
assign s24_g14[16] = s25[16] ^ s25[25];
assign s24_g14[15] = s25[15] ^ s25[25];
assign s24_g14[14] = s25[14] ^ s25[25];
assign s24_g14[13] = s25[13];
assign s24_g14[12] = s25[12];
assign s24_g14[11] = s25[11];
assign s24_g14[10] = s25[10];
assign s24_g14[9]  = s25[9]  ^ s25[25];
assign s24_g14[8]  = s25[8];
assign s24_g14[7]  = s25[7];
assign s24_g14[6]  = s25[6];
assign s24_g14[5]  = s25[5];
assign s24_g14[4]  = s25[4];
assign s24_g14[3]  = s25[3];
assign s24_g14[2]  = s25[2];
assign s24_g14[1]  = s25[1];
assign s24_g14[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s24_g15[31] = s25[31];
assign s24_g15[30] = s25[30];
assign s24_g15[29] = s25[29];
assign s24_g15[28] = s25[28];
assign s24_g15[27] = s25[27];
assign s24_g15[26] = s25[26];
assign s24_g15[25] = 1'b0;
assign s24_g15[24] = s25[24] ^ s25[25];
assign s24_g15[23] = s25[23] ^ s25[25];
assign s24_g15[22] = s25[22] ^ s25[25];
assign s24_g15[21] = s25[21] ^ s25[25];
assign s24_g15[20] = s25[20];
assign s24_g15[19] = s25[19];
assign s24_g15[18] = s25[18];
assign s24_g15[17] = s25[17];
assign s24_g15[16] = s25[16];
assign s24_g15[15] = s25[15] ^ s25[25];
assign s24_g15[14] = s25[14] ^ s25[25];
assign s24_g15[13] = s25[13];
assign s24_g15[12] = s25[12] ^ s25[25];
assign s24_g15[11] = s25[11];
assign s24_g15[10] = s25[10];
assign s24_g15[9]  = s25[9]  ^ s25[25];
assign s24_g15[8]  = s25[8];
assign s24_g15[7]  = s25[7];
assign s24_g15[6]  = s25[6];
assign s24_g15[5]  = s25[5];
assign s24_g15[4]  = s25[4];
assign s24_g15[3]  = s25[3];
assign s24_g15[2]  = s25[2];
assign s24_g15[1]  = s25[1];
assign s24_g15[0]  = s25[0];

///////////////////////////////////////////////////////////////////////////
// Stage 25 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s24 =
    (poly_sel == 4'd0)  ? s24_g0  :
    (poly_sel == 4'd1)  ? s24_g1  :
    (poly_sel == 4'd2)  ? s24_g2  :
    (poly_sel == 4'd3)  ? s24_g3  :
    (poly_sel == 4'd4)  ? s24_g4  :
    (poly_sel == 4'd5)  ? s24_g5  :
    (poly_sel == 4'd6)  ? s24_g6  :
    (poly_sel == 4'd7)  ? s24_g7  :
    (poly_sel == 4'd8)  ? s24_g8  :
    (poly_sel == 4'd9)  ? s24_g9  :
    (poly_sel == 4'd10) ? s24_g10 :
    (poly_sel == 4'd11) ? s24_g11 :
    (poly_sel == 4'd12) ? s24_g12 :
    (poly_sel == 4'd13) ? s24_g13 :
    (poly_sel == 4'd14) ? s24_g14 :
                          s24_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 24 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s23_g0;
wire [31:0] s23_g1;
wire [31:0] s23_g2;
wire [31:0] s23_g3;
wire [31:0] s23_g4;
wire [31:0] s23_g5;
wire [31:0] s23_g6;
wire [31:0] s23_g7;
wire [31:0] s23_g8;
wire [31:0] s23_g9;
wire [31:0] s23_g10;
wire [31:0] s23_g11;
wire [31:0] s23_g12;
wire [31:0] s23_g13;
wire [31:0] s23_g14;
wire [31:0] s23_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s23_g0[31] = s24[31];
assign s23_g0[30] = s24[30];
assign s23_g0[29] = s24[29];
assign s23_g0[28] = s24[28];
assign s23_g0[27] = s24[27];
assign s23_g0[26] = s24[26];
assign s23_g0[25] = s24[25];
assign s23_g0[24] = 1'b0;
assign s23_g0[23] = s24[23];
assign s23_g0[22] = s24[22];
assign s23_g0[21] = s24[21] ^ s24[24];
assign s23_g0[20] = s24[20] ^ s24[24];
assign s23_g0[19] = s24[19];
assign s23_g0[18] = s24[18] ^ s24[24];
assign s23_g0[17] = s24[17];
assign s23_g0[16] = s24[16] ^ s24[24];
assign s23_g0[15] = s24[15] ^ s24[24];
assign s23_g0[14] = s24[14] ^ s24[24];
assign s23_g0[13] = s24[13];
assign s23_g0[12] = s24[12];
assign s23_g0[11] = s24[11] ^ s24[24];
assign s23_g0[10] = s24[10];
assign s23_g0[9]  = s24[9];
assign s23_g0[8]  = s24[8]  ^ s24[24];
assign s23_g0[7]  = s24[7];
assign s23_g0[6]  = s24[6];
assign s23_g0[5]  = s24[5];
assign s23_g0[4]  = s24[4];
assign s23_g0[3]  = s24[3];
assign s23_g0[2]  = s24[2];
assign s23_g0[1]  = s24[1];
assign s23_g0[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s23_g1[31] = s24[31];
assign s23_g1[30] = s24[30];
assign s23_g1[29] = s24[29];
assign s23_g1[28] = s24[28];
assign s23_g1[27] = s24[27];
assign s23_g1[26] = s24[26];
assign s23_g1[25] = s24[25];
assign s23_g1[24] = 1'b0;
assign s23_g1[23] = s24[23] ^ s24[24];
assign s23_g1[22] = s24[22];
assign s23_g1[21] = s24[21];
assign s23_g1[20] = s24[20] ^ s24[24];
assign s23_g1[19] = s24[19];
assign s23_g1[18] = s24[18] ^ s24[24];
assign s23_g1[17] = s24[17];
assign s23_g1[16] = s24[16] ^ s24[24];
assign s23_g1[15] = s24[15];
assign s23_g1[14] = s24[14];
assign s23_g1[13] = s24[13] ^ s24[24];
assign s23_g1[12] = s24[12];
assign s23_g1[11] = s24[11] ^ s24[24];
assign s23_g1[10] = s24[10];
assign s23_g1[9]  = s24[9]  ^ s24[24];
assign s23_g1[8]  = s24[8]  ^ s24[24];
assign s23_g1[7]  = s24[7];
assign s23_g1[6]  = s24[6];
assign s23_g1[5]  = s24[5];
assign s23_g1[4]  = s24[4];
assign s23_g1[3]  = s24[3];
assign s23_g1[2]  = s24[2];
assign s23_g1[1]  = s24[1];
assign s23_g1[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s23_g2[31] = s24[31];
assign s23_g2[30] = s24[30];
assign s23_g2[29] = s24[29];
assign s23_g2[28] = s24[28];
assign s23_g2[27] = s24[27];
assign s23_g2[26] = s24[26];
assign s23_g2[25] = s24[25];
assign s23_g2[24] = 1'b0;
assign s23_g2[23] = s24[23] ^ s24[24];
assign s23_g2[22] = s24[22] ^ s24[24];
assign s23_g2[21] = s24[21];
assign s23_g2[20] = s24[20] ^ s24[24];
assign s23_g2[19] = s24[19];
assign s23_g2[18] = s24[18] ^ s24[24];
assign s23_g2[17] = s24[17];
assign s23_g2[16] = s24[16];
assign s23_g2[15] = s24[15] ^ s24[24];
assign s23_g2[14] = s24[14];
assign s23_g2[13] = s24[13] ^ s24[24];
assign s23_g2[12] = s24[12] ^ s24[24];
assign s23_g2[11] = s24[11];
assign s23_g2[10] = s24[10];
assign s23_g2[9]  = s24[9];
assign s23_g2[8]  = s24[8]  ^ s24[24];
assign s23_g2[7]  = s24[7];
assign s23_g2[6]  = s24[6];
assign s23_g2[5]  = s24[5];
assign s23_g2[4]  = s24[4];
assign s23_g2[3]  = s24[3];
assign s23_g2[2]  = s24[2];
assign s23_g2[1]  = s24[1];
assign s23_g2[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s23_g3[31] = s24[31];
assign s23_g3[30] = s24[30];
assign s23_g3[29] = s24[29];
assign s23_g3[28] = s24[28];
assign s23_g3[27] = s24[27];
assign s23_g3[26] = s24[26];
assign s23_g3[25] = s24[25];
assign s23_g3[24] = 1'b0;
assign s23_g3[23] = s24[23];
assign s23_g3[22] = s24[22] ^ s24[24];
assign s23_g3[21] = s24[21];
assign s23_g3[20] = s24[20];
assign s23_g3[19] = s24[19] ^ s24[24];
assign s23_g3[18] = s24[18];
assign s23_g3[17] = s24[17] ^ s24[24];
assign s23_g3[16] = s24[16];
assign s23_g3[15] = s24[15] ^ s24[24];
assign s23_g3[14] = s24[14];
assign s23_g3[13] = s24[13] ^ s24[24];
assign s23_g3[12] = s24[12] ^ s24[24];
assign s23_g3[11] = s24[11];
assign s23_g3[10] = s24[10] ^ s24[24];
assign s23_g3[9]  = s24[9];
assign s23_g3[8]  = s24[8]  ^ s24[24];
assign s23_g3[7]  = s24[7];
assign s23_g3[6]  = s24[6];
assign s23_g3[5]  = s24[5];
assign s23_g3[4]  = s24[4];
assign s23_g3[3]  = s24[3];
assign s23_g3[2]  = s24[2];
assign s23_g3[1]  = s24[1];
assign s23_g3[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s23_g4[31] = s24[31];
assign s23_g4[30] = s24[30];
assign s23_g4[29] = s24[29];
assign s23_g4[28] = s24[28];
assign s23_g4[27] = s24[27];
assign s23_g4[26] = s24[26];
assign s23_g4[25] = s24[25];
assign s23_g4[24] = 1'b0;
assign s23_g4[23] = s24[23] ^ s24[24];
assign s23_g4[22] = s24[22];
assign s23_g4[21] = s24[21] ^ s24[24];
assign s23_g4[20] = s24[20];
assign s23_g4[19] = s24[19];
assign s23_g4[18] = s24[18];
assign s23_g4[17] = s24[17] ^ s24[24];
assign s23_g4[16] = s24[16];
assign s23_g4[15] = s24[15] ^ s24[24];
assign s23_g4[14] = s24[14];
assign s23_g4[13] = s24[13];
assign s23_g4[12] = s24[12] ^ s24[24];
assign s23_g4[11] = s24[11];
assign s23_g4[10] = s24[10];
assign s23_g4[9]  = s24[9];
assign s23_g4[8]  = s24[8]  ^ s24[24];
assign s23_g4[7]  = s24[7];
assign s23_g4[6]  = s24[6];
assign s23_g4[5]  = s24[5];
assign s23_g4[4]  = s24[4];
assign s23_g4[3]  = s24[3];
assign s23_g4[2]  = s24[2];
assign s23_g4[1]  = s24[1];
assign s23_g4[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s23_g5[31] = s24[31];
assign s23_g5[30] = s24[30];
assign s23_g5[29] = s24[29];
assign s23_g5[28] = s24[28];
assign s23_g5[27] = s24[27];
assign s23_g5[26] = s24[26];
assign s23_g5[25] = s24[25];
assign s23_g5[24] = 1'b0;
assign s23_g5[23] = s24[23];
assign s23_g5[22] = s24[22] ^ s24[24];
assign s23_g5[21] = s24[21] ^ s24[24];
assign s23_g5[20] = s24[20] ^ s24[24];
assign s23_g5[19] = s24[19] ^ s24[24];
assign s23_g5[18] = s24[18] ^ s24[24];
assign s23_g5[17] = s24[17] ^ s24[24];
assign s23_g5[16] = s24[16];
assign s23_g5[15] = s24[15] ^ s24[24];
assign s23_g5[14] = s24[14] ^ s24[24];
assign s23_g5[13] = s24[13] ^ s24[24];
assign s23_g5[12] = s24[12];
assign s23_g5[11] = s24[11] ^ s24[24];
assign s23_g5[10] = s24[10] ^ s24[24];
assign s23_g5[9]  = s24[9];
assign s23_g5[8]  = s24[8]  ^ s24[24];
assign s23_g5[7]  = s24[7];
assign s23_g5[6]  = s24[6];
assign s23_g5[5]  = s24[5];
assign s23_g5[4]  = s24[4];
assign s23_g5[3]  = s24[3];
assign s23_g5[2]  = s24[2];
assign s23_g5[1]  = s24[1];
assign s23_g5[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s23_g6[31] = s24[31];
assign s23_g6[30] = s24[30];
assign s23_g6[29] = s24[29];
assign s23_g6[28] = s24[28];
assign s23_g6[27] = s24[27];
assign s23_g6[26] = s24[26];
assign s23_g6[25] = s24[25];
assign s23_g6[24] = 1'b0;
assign s23_g6[23] = s24[23] ^ s24[24];
assign s23_g6[22] = s24[22];
assign s23_g6[21] = s24[21] ^ s24[24];
assign s23_g6[20] = s24[20];
assign s23_g6[19] = s24[19];
assign s23_g6[18] = s24[18];
assign s23_g6[17] = s24[17] ^ s24[24];
assign s23_g6[16] = s24[16] ^ s24[24];
assign s23_g6[15] = s24[15];
assign s23_g6[14] = s24[14];
assign s23_g6[13] = s24[13];
assign s23_g6[12] = s24[12] ^ s24[24];
assign s23_g6[11] = s24[11] ^ s24[24];
assign s23_g6[10] = s24[10];
assign s23_g6[9]  = s24[9]  ^ s24[24];
assign s23_g6[8]  = s24[8]  ^ s24[24];
assign s23_g6[7]  = s24[7];
assign s23_g6[6]  = s24[6];
assign s23_g6[5]  = s24[5];
assign s23_g6[4]  = s24[4];
assign s23_g6[3]  = s24[3];
assign s23_g6[2]  = s24[2];
assign s23_g6[1]  = s24[1];
assign s23_g6[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s23_g7[31] = s24[31];
assign s23_g7[30] = s24[30];
assign s23_g7[29] = s24[29];
assign s23_g7[28] = s24[28];
assign s23_g7[27] = s24[27];
assign s23_g7[26] = s24[26];
assign s23_g7[25] = s24[25];
assign s23_g7[24] = 1'b0;
assign s23_g7[23] = s24[23];
assign s23_g7[22] = s24[22] ^ s24[24];
assign s23_g7[21] = s24[21] ^ s24[24];
assign s23_g7[20] = s24[20] ^ s24[24];
assign s23_g7[19] = s24[19] ^ s24[24];
assign s23_g7[18] = s24[18] ^ s24[24];
assign s23_g7[17] = s24[17];
assign s23_g7[16] = s24[16];
assign s23_g7[15] = s24[15] ^ s24[24];
assign s23_g7[14] = s24[14];
assign s23_g7[13] = s24[13] ^ s24[24];
assign s23_g7[12] = s24[12];
assign s23_g7[11] = s24[11];
assign s23_g7[10] = s24[10];
assign s23_g7[9]  = s24[9];
assign s23_g7[8]  = s24[8]  ^ s24[24];
assign s23_g7[7]  = s24[7];
assign s23_g7[6]  = s24[6];
assign s23_g7[5]  = s24[5];
assign s23_g7[4]  = s24[4];
assign s23_g7[3]  = s24[3];
assign s23_g7[2]  = s24[2];
assign s23_g7[1]  = s24[1];
assign s23_g7[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s23_g8[31] = s24[31];
assign s23_g8[30] = s24[30];
assign s23_g8[29] = s24[29];
assign s23_g8[28] = s24[28];
assign s23_g8[27] = s24[27];
assign s23_g8[26] = s24[26];
assign s23_g8[25] = s24[25];
assign s23_g8[24] = 1'b0;
assign s23_g8[23] = s24[23] ^ s24[24];
assign s23_g8[22] = s24[22] ^ s24[24];
assign s23_g8[21] = s24[21];
assign s23_g8[20] = s24[20];
assign s23_g8[19] = s24[19];
assign s23_g8[18] = s24[18] ^ s24[24];
assign s23_g8[17] = s24[17];
assign s23_g8[16] = s24[16] ^ s24[24];
assign s23_g8[15] = s24[15];
assign s23_g8[14] = s24[14] ^ s24[24];
assign s23_g8[13] = s24[13];
assign s23_g8[12] = s24[12] ^ s24[24];
assign s23_g8[11] = s24[11];
assign s23_g8[10] = s24[10];
assign s23_g8[9]  = s24[9]  ^ s24[24];
assign s23_g8[8]  = s24[8]  ^ s24[24];
assign s23_g8[7]  = s24[7];
assign s23_g8[6]  = s24[6];
assign s23_g8[5]  = s24[5];
assign s23_g8[4]  = s24[4];
assign s23_g8[3]  = s24[3];
assign s23_g8[2]  = s24[2];
assign s23_g8[1]  = s24[1];
assign s23_g8[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s23_g9[31] = s24[31];
assign s23_g9[30] = s24[30];
assign s23_g9[29] = s24[29];
assign s23_g9[28] = s24[28];
assign s23_g9[27] = s24[27];
assign s23_g9[26] = s24[26];
assign s23_g9[25] = s24[25];
assign s23_g9[24] = 1'b0;
assign s23_g9[23] = s24[23];
assign s23_g9[22] = s24[22] ^ s24[24];
assign s23_g9[21] = s24[21] ^ s24[24];
assign s23_g9[20] = s24[20] ^ s24[24];
assign s23_g9[19] = s24[19] ^ s24[24];
assign s23_g9[18] = s24[18] ^ s24[24];
assign s23_g9[17] = s24[17];
assign s23_g9[16] = s24[16] ^ s24[24];
assign s23_g9[15] = s24[15] ^ s24[24];
assign s23_g9[14] = s24[14] ^ s24[24];
assign s23_g9[13] = s24[13];
assign s23_g9[12] = s24[12];
assign s23_g9[11] = s24[11];
assign s23_g9[10] = s24[10] ^ s24[24];
assign s23_g9[9]  = s24[9];
assign s23_g9[8]  = s24[8]  ^ s24[24];
assign s23_g9[7]  = s24[7];
assign s23_g9[6]  = s24[6];
assign s23_g9[5]  = s24[5];
assign s23_g9[4]  = s24[4];
assign s23_g9[3]  = s24[3];
assign s23_g9[2]  = s24[2];
assign s23_g9[1]  = s24[1];
assign s23_g9[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s23_g10[31] = s24[31];
assign s23_g10[30] = s24[30];
assign s23_g10[29] = s24[29];
assign s23_g10[28] = s24[28];
assign s23_g10[27] = s24[27];
assign s23_g10[26] = s24[26];
assign s23_g10[25] = s24[25];
assign s23_g10[24] = 1'b0;
assign s23_g10[23] = s24[23];
assign s23_g10[22] = s24[22];
assign s23_g10[21] = s24[21];
assign s23_g10[20] = s24[20];
assign s23_g10[19] = s24[19] ^ s24[24];
assign s23_g10[18] = s24[18] ^ s24[24];
assign s23_g10[17] = s24[17];
assign s23_g10[16] = s24[16] ^ s24[24];
assign s23_g10[15] = s24[15] ^ s24[24];
assign s23_g10[14] = s24[14];
assign s23_g10[13] = s24[13];
assign s23_g10[12] = s24[12];
assign s23_g10[11] = s24[11];
assign s23_g10[10] = s24[10];
assign s23_g10[9]  = s24[9]  ^ s24[24];
assign s23_g10[8]  = s24[8]  ^ s24[24];
assign s23_g10[7]  = s24[7];
assign s23_g10[6]  = s24[6];
assign s23_g10[5]  = s24[5];
assign s23_g10[4]  = s24[4];
assign s23_g10[3]  = s24[3];
assign s23_g10[2]  = s24[2];
assign s23_g10[1]  = s24[1];
assign s23_g10[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s23_g11[31] = s24[31];
assign s23_g11[30] = s24[30];
assign s23_g11[29] = s24[29];
assign s23_g11[28] = s24[28];
assign s23_g11[27] = s24[27];
assign s23_g11[26] = s24[26];
assign s23_g11[25] = s24[25];
assign s23_g11[24] = 1'b0;
assign s23_g11[23] = s24[23] ^ s24[24];
assign s23_g11[22] = s24[22];
assign s23_g11[21] = s24[21] ^ s24[24];
assign s23_g11[20] = s24[20] ^ s24[24];
assign s23_g11[19] = s24[19];
assign s23_g11[18] = s24[18];
assign s23_g11[17] = s24[17] ^ s24[24];
assign s23_g11[16] = s24[16];
assign s23_g11[15] = s24[15] ^ s24[24];
assign s23_g11[14] = s24[14] ^ s24[24];
assign s23_g11[13] = s24[13] ^ s24[24];
assign s23_g11[12] = s24[12];
assign s23_g11[11] = s24[11] ^ s24[24];
assign s23_g11[10] = s24[10];
assign s23_g11[9]  = s24[9]  ^ s24[24];
assign s23_g11[8]  = s24[8]  ^ s24[24];
assign s23_g11[7]  = s24[7];
assign s23_g11[6]  = s24[6];
assign s23_g11[5]  = s24[5];
assign s23_g11[4]  = s24[4];
assign s23_g11[3]  = s24[3];
assign s23_g11[2]  = s24[2];
assign s23_g11[1]  = s24[1];
assign s23_g11[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s23_g12[31] = s24[31];
assign s23_g12[30] = s24[30];
assign s23_g12[29] = s24[29];
assign s23_g12[28] = s24[28];
assign s23_g12[27] = s24[27];
assign s23_g12[26] = s24[26];
assign s23_g12[25] = s24[25];
assign s23_g12[24] = 1'b0;
assign s23_g12[23] = s24[23] ^ s24[24];
assign s23_g12[22] = s24[22] ^ s24[24];
assign s23_g12[21] = s24[21];
assign s23_g12[20] = s24[20] ^ s24[24];
assign s23_g12[19] = s24[19];
assign s23_g12[18] = s24[18] ^ s24[24];
assign s23_g12[17] = s24[17];
assign s23_g12[16] = s24[16] ^ s24[24];
assign s23_g12[15] = s24[15];
assign s23_g12[14] = s24[14];
assign s23_g12[13] = s24[13] ^ s24[24];
assign s23_g12[12] = s24[12];
assign s23_g12[11] = s24[11] ^ s24[24];
assign s23_g12[10] = s24[10] ^ s24[24];
assign s23_g12[9]  = s24[9]  ^ s24[24];
assign s23_g12[8]  = s24[8]  ^ s24[24];
assign s23_g12[7]  = s24[7];
assign s23_g12[6]  = s24[6];
assign s23_g12[5]  = s24[5];
assign s23_g12[4]  = s24[4];
assign s23_g12[3]  = s24[3];
assign s23_g12[2]  = s24[2];
assign s23_g12[1]  = s24[1];
assign s23_g12[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s23_g13[31] = s24[31];
assign s23_g13[30] = s24[30];
assign s23_g13[29] = s24[29];
assign s23_g13[28] = s24[28];
assign s23_g13[27] = s24[27];
assign s23_g13[26] = s24[26];
assign s23_g13[25] = s24[25];
assign s23_g13[24] = 1'b0;
assign s23_g13[23] = s24[23] ^ s24[24];
assign s23_g13[22] = s24[22];
assign s23_g13[21] = s24[21];
assign s23_g13[20] = s24[20] ^ s24[24];
assign s23_g13[19] = s24[19] ^ s24[24];
assign s23_g13[18] = s24[18] ^ s24[24];
assign s23_g13[17] = s24[17] ^ s24[24];
assign s23_g13[16] = s24[16] ^ s24[24];
assign s23_g13[15] = s24[15] ^ s24[24];
assign s23_g13[14] = s24[14];
assign s23_g13[13] = s24[13] ^ s24[24];
assign s23_g13[12] = s24[12] ^ s24[24];
assign s23_g13[11] = s24[11];
assign s23_g13[10] = s24[10] ^ s24[24];
assign s23_g13[9]  = s24[9]  ^ s24[24];
assign s23_g13[8]  = s24[8]  ^ s24[24];
assign s23_g13[7]  = s24[7];
assign s23_g13[6]  = s24[6];
assign s23_g13[5]  = s24[5];
assign s23_g13[4]  = s24[4];
assign s23_g13[3]  = s24[3];
assign s23_g13[2]  = s24[2];
assign s23_g13[1]  = s24[1];
assign s23_g13[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s23_g14[31] = s24[31];
assign s23_g14[30] = s24[30];
assign s23_g14[29] = s24[29];
assign s23_g14[28] = s24[28];
assign s23_g14[27] = s24[27];
assign s23_g14[26] = s24[26];
assign s23_g14[25] = s24[25];
assign s23_g14[24] = 1'b0;
assign s23_g14[23] = s24[23];
assign s23_g14[22] = s24[22] ^ s24[24];
assign s23_g14[21] = s24[21];
assign s23_g14[20] = s24[20];
assign s23_g14[19] = s24[19];
assign s23_g14[18] = s24[18] ^ s24[24];
assign s23_g14[17] = s24[17];
assign s23_g14[16] = s24[16];
assign s23_g14[15] = s24[15] ^ s24[24];
assign s23_g14[14] = s24[14] ^ s24[24];
assign s23_g14[13] = s24[13] ^ s24[24];
assign s23_g14[12] = s24[12];
assign s23_g14[11] = s24[11];
assign s23_g14[10] = s24[10];
assign s23_g14[9]  = s24[9];
assign s23_g14[8]  = s24[8]  ^ s24[24];
assign s23_g14[7]  = s24[7];
assign s23_g14[6]  = s24[6];
assign s23_g14[5]  = s24[5];
assign s23_g14[4]  = s24[4];
assign s23_g14[3]  = s24[3];
assign s23_g14[2]  = s24[2];
assign s23_g14[1]  = s24[1];
assign s23_g14[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s23_g15[31] = s24[31];
assign s23_g15[30] = s24[30];
assign s23_g15[29] = s24[29];
assign s23_g15[28] = s24[28];
assign s23_g15[27] = s24[27];
assign s23_g15[26] = s24[26];
assign s23_g15[25] = s24[25];
assign s23_g15[24] = 1'b0;
assign s23_g15[23] = s24[23] ^ s24[24];
assign s23_g15[22] = s24[22] ^ s24[24];
assign s23_g15[21] = s24[21] ^ s24[24];
assign s23_g15[20] = s24[20] ^ s24[24];
assign s23_g15[19] = s24[19];
assign s23_g15[18] = s24[18];
assign s23_g15[17] = s24[17];
assign s23_g15[16] = s24[16];
assign s23_g15[15] = s24[15];
assign s23_g15[14] = s24[14] ^ s24[24];
assign s23_g15[13] = s24[13] ^ s24[24];
assign s23_g15[12] = s24[12];
assign s23_g15[11] = s24[11] ^ s24[24];
assign s23_g15[10] = s24[10];
assign s23_g15[9]  = s24[9];
assign s23_g15[8]  = s24[8]  ^ s24[24];
assign s23_g15[7]  = s24[7];
assign s23_g15[6]  = s24[6];
assign s23_g15[5]  = s24[5];
assign s23_g15[4]  = s24[4];
assign s23_g15[3]  = s24[3];
assign s23_g15[2]  = s24[2];
assign s23_g15[1]  = s24[1];
assign s23_g15[0]  = s24[0];

///////////////////////////////////////////////////////////////////////////
// Stage 24 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s23 =
    (poly_sel == 4'd0)  ? s23_g0  :
    (poly_sel == 4'd1)  ? s23_g1  :
    (poly_sel == 4'd2)  ? s23_g2  :
    (poly_sel == 4'd3)  ? s23_g3  :
    (poly_sel == 4'd4)  ? s23_g4  :
    (poly_sel == 4'd5)  ? s23_g5  :
    (poly_sel == 4'd6)  ? s23_g6  :
    (poly_sel == 4'd7)  ? s23_g7  :
    (poly_sel == 4'd8)  ? s23_g8  :
    (poly_sel == 4'd9)  ? s23_g9  :
    (poly_sel == 4'd10) ? s23_g10 :
    (poly_sel == 4'd11) ? s23_g11 :
    (poly_sel == 4'd12) ? s23_g12 :
    (poly_sel == 4'd13) ? s23_g13 :
    (poly_sel == 4'd14) ? s23_g14 :
                          s23_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 23 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s22_g0;
wire [31:0] s22_g1;
wire [31:0] s22_g2;
wire [31:0] s22_g3;
wire [31:0] s22_g4;
wire [31:0] s22_g5;
wire [31:0] s22_g6;
wire [31:0] s22_g7;
wire [31:0] s22_g8;
wire [31:0] s22_g9;
wire [31:0] s22_g10;
wire [31:0] s22_g11;
wire [31:0] s22_g12;
wire [31:0] s22_g13;
wire [31:0] s22_g14;
wire [31:0] s22_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s22_g0[31] = s23[31];
assign s22_g0[30] = s23[30];
assign s22_g0[29] = s23[29];
assign s22_g0[28] = s23[28];
assign s22_g0[27] = s23[27];
assign s22_g0[26] = s23[26];
assign s22_g0[25] = s23[25];
assign s22_g0[24] = s23[24];
assign s22_g0[23] = 1'b0;
assign s22_g0[22] = s23[22];
assign s22_g0[21] = s23[21];
assign s22_g0[20] = s23[20] ^ s23[23];
assign s22_g0[19] = s23[19] ^ s23[23];
assign s22_g0[18] = s23[18];
assign s22_g0[17] = s23[17] ^ s23[23];
assign s22_g0[16] = s23[16];
assign s22_g0[15] = s23[15] ^ s23[23];
assign s22_g0[14] = s23[14] ^ s23[23];
assign s22_g0[13] = s23[13] ^ s23[23];
assign s22_g0[12] = s23[12];
assign s22_g0[11] = s23[11];
assign s22_g0[10] = s23[10] ^ s23[23];
assign s22_g0[9]  = s23[9];
assign s22_g0[8]  = s23[8];
assign s22_g0[7]  = s23[7]  ^ s23[23];
assign s22_g0[6]  = s23[6];
assign s22_g0[5]  = s23[5];
assign s22_g0[4]  = s23[4];
assign s22_g0[3]  = s23[3];
assign s22_g0[2]  = s23[2];
assign s22_g0[1]  = s23[1];
assign s22_g0[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s22_g1[31] = s23[31];
assign s22_g1[30] = s23[30];
assign s22_g1[29] = s23[29];
assign s22_g1[28] = s23[28];
assign s22_g1[27] = s23[27];
assign s22_g1[26] = s23[26];
assign s22_g1[25] = s23[25];
assign s22_g1[24] = s23[24];
assign s22_g1[23] = 1'b0;
assign s22_g1[22] = s23[22] ^ s23[23];
assign s22_g1[21] = s23[21];
assign s22_g1[20] = s23[20];
assign s22_g1[19] = s23[19] ^ s23[23];
assign s22_g1[18] = s23[18];
assign s22_g1[17] = s23[17] ^ s23[23];
assign s22_g1[16] = s23[16];
assign s22_g1[15] = s23[15] ^ s23[23];
assign s22_g1[14] = s23[14];
assign s22_g1[13] = s23[13];
assign s22_g1[12] = s23[12] ^ s23[23];
assign s22_g1[11] = s23[11];
assign s22_g1[10] = s23[10] ^ s23[23];
assign s22_g1[9]  = s23[9];
assign s22_g1[8]  = s23[8]  ^ s23[23];
assign s22_g1[7]  = s23[7]  ^ s23[23];
assign s22_g1[6]  = s23[6];
assign s22_g1[5]  = s23[5];
assign s22_g1[4]  = s23[4];
assign s22_g1[3]  = s23[3];
assign s22_g1[2]  = s23[2];
assign s22_g1[1]  = s23[1];
assign s22_g1[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s22_g2[31] = s23[31];
assign s22_g2[30] = s23[30];
assign s22_g2[29] = s23[29];
assign s22_g2[28] = s23[28];
assign s22_g2[27] = s23[27];
assign s22_g2[26] = s23[26];
assign s22_g2[25] = s23[25];
assign s22_g2[24] = s23[24];
assign s22_g2[23] = 1'b0;
assign s22_g2[22] = s23[22] ^ s23[23];
assign s22_g2[21] = s23[21] ^ s23[23];
assign s22_g2[20] = s23[20];
assign s22_g2[19] = s23[19] ^ s23[23];
assign s22_g2[18] = s23[18];
assign s22_g2[17] = s23[17] ^ s23[23];
assign s22_g2[16] = s23[16];
assign s22_g2[15] = s23[15];
assign s22_g2[14] = s23[14] ^ s23[23];
assign s22_g2[13] = s23[13];
assign s22_g2[12] = s23[12] ^ s23[23];
assign s22_g2[11] = s23[11] ^ s23[23];
assign s22_g2[10] = s23[10];
assign s22_g2[9]  = s23[9];
assign s22_g2[8]  = s23[8];
assign s22_g2[7]  = s23[7]  ^ s23[23];
assign s22_g2[6]  = s23[6];
assign s22_g2[5]  = s23[5];
assign s22_g2[4]  = s23[4];
assign s22_g2[3]  = s23[3];
assign s22_g2[2]  = s23[2];
assign s22_g2[1]  = s23[1];
assign s22_g2[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s22_g3[31] = s23[31];
assign s22_g3[30] = s23[30];
assign s22_g3[29] = s23[29];
assign s22_g3[28] = s23[28];
assign s22_g3[27] = s23[27];
assign s22_g3[26] = s23[26];
assign s22_g3[25] = s23[25];
assign s22_g3[24] = s23[24];
assign s22_g3[23] = 1'b0;
assign s22_g3[22] = s23[22];
assign s22_g3[21] = s23[21] ^ s23[23];
assign s22_g3[20] = s23[20];
assign s22_g3[19] = s23[19];
assign s22_g3[18] = s23[18] ^ s23[23];
assign s22_g3[17] = s23[17];
assign s22_g3[16] = s23[16] ^ s23[23];
assign s22_g3[15] = s23[15];
assign s22_g3[14] = s23[14] ^ s23[23];
assign s22_g3[13] = s23[13];
assign s22_g3[12] = s23[12] ^ s23[23];
assign s22_g3[11] = s23[11] ^ s23[23];
assign s22_g3[10] = s23[10];
assign s22_g3[9]  = s23[9]  ^ s23[23];
assign s22_g3[8]  = s23[8];
assign s22_g3[7]  = s23[7]  ^ s23[23];
assign s22_g3[6]  = s23[6];
assign s22_g3[5]  = s23[5];
assign s22_g3[4]  = s23[4];
assign s22_g3[3]  = s23[3];
assign s22_g3[2]  = s23[2];
assign s22_g3[1]  = s23[1];
assign s22_g3[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s22_g4[31] = s23[31];
assign s22_g4[30] = s23[30];
assign s22_g4[29] = s23[29];
assign s22_g4[28] = s23[28];
assign s22_g4[27] = s23[27];
assign s22_g4[26] = s23[26];
assign s22_g4[25] = s23[25];
assign s22_g4[24] = s23[24];
assign s22_g4[23] = 1'b0;
assign s22_g4[22] = s23[22] ^ s23[23];
assign s22_g4[21] = s23[21];
assign s22_g4[20] = s23[20] ^ s23[23];
assign s22_g4[19] = s23[19];
assign s22_g4[18] = s23[18];
assign s22_g4[17] = s23[17];
assign s22_g4[16] = s23[16] ^ s23[23];
assign s22_g4[15] = s23[15];
assign s22_g4[14] = s23[14] ^ s23[23];
assign s22_g4[13] = s23[13];
assign s22_g4[12] = s23[12];
assign s22_g4[11] = s23[11] ^ s23[23];
assign s22_g4[10] = s23[10];
assign s22_g4[9]  = s23[9];
assign s22_g4[8]  = s23[8];
assign s22_g4[7]  = s23[7]  ^ s23[23];
assign s22_g4[6]  = s23[6];
assign s22_g4[5]  = s23[5];
assign s22_g4[4]  = s23[4];
assign s22_g4[3]  = s23[3];
assign s22_g4[2]  = s23[2];
assign s22_g4[1]  = s23[1];
assign s22_g4[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s22_g5[31] = s23[31];
assign s22_g5[30] = s23[30];
assign s22_g5[29] = s23[29];
assign s22_g5[28] = s23[28];
assign s22_g5[27] = s23[27];
assign s22_g5[26] = s23[26];
assign s22_g5[25] = s23[25];
assign s22_g5[24] = s23[24];
assign s22_g5[23] = 1'b0;
assign s22_g5[22] = s23[22];
assign s22_g5[21] = s23[21] ^ s23[23];
assign s22_g5[20] = s23[20] ^ s23[23];
assign s22_g5[19] = s23[19] ^ s23[23];
assign s22_g5[18] = s23[18] ^ s23[23];
assign s22_g5[17] = s23[17] ^ s23[23];
assign s22_g5[16] = s23[16] ^ s23[23];
assign s22_g5[15] = s23[15];
assign s22_g5[14] = s23[14] ^ s23[23];
assign s22_g5[13] = s23[13] ^ s23[23];
assign s22_g5[12] = s23[12] ^ s23[23];
assign s22_g5[11] = s23[11];
assign s22_g5[10] = s23[10] ^ s23[23];
assign s22_g5[9]  = s23[9]  ^ s23[23];
assign s22_g5[8]  = s23[8];
assign s22_g5[7]  = s23[7]  ^ s23[23];
assign s22_g5[6]  = s23[6];
assign s22_g5[5]  = s23[5];
assign s22_g5[4]  = s23[4];
assign s22_g5[3]  = s23[3];
assign s22_g5[2]  = s23[2];
assign s22_g5[1]  = s23[1];
assign s22_g5[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s22_g6[31] = s23[31];
assign s22_g6[30] = s23[30];
assign s22_g6[29] = s23[29];
assign s22_g6[28] = s23[28];
assign s22_g6[27] = s23[27];
assign s22_g6[26] = s23[26];
assign s22_g6[25] = s23[25];
assign s22_g6[24] = s23[24];
assign s22_g6[23] = 1'b0;
assign s22_g6[22] = s23[22] ^ s23[23];
assign s22_g6[21] = s23[21];
assign s22_g6[20] = s23[20] ^ s23[23];
assign s22_g6[19] = s23[19];
assign s22_g6[18] = s23[18];
assign s22_g6[17] = s23[17];
assign s22_g6[16] = s23[16] ^ s23[23];
assign s22_g6[15] = s23[15] ^ s23[23];
assign s22_g6[14] = s23[14];
assign s22_g6[13] = s23[13];
assign s22_g6[12] = s23[12];
assign s22_g6[11] = s23[11] ^ s23[23];
assign s22_g6[10] = s23[10] ^ s23[23];
assign s22_g6[9]  = s23[9];
assign s22_g6[8]  = s23[8]  ^ s23[23];
assign s22_g6[7]  = s23[7]  ^ s23[23];
assign s22_g6[6]  = s23[6];
assign s22_g6[5]  = s23[5];
assign s22_g6[4]  = s23[4];
assign s22_g6[3]  = s23[3];
assign s22_g6[2]  = s23[2];
assign s22_g6[1]  = s23[1];
assign s22_g6[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s22_g7[31] = s23[31];
assign s22_g7[30] = s23[30];
assign s22_g7[29] = s23[29];
assign s22_g7[28] = s23[28];
assign s22_g7[27] = s23[27];
assign s22_g7[26] = s23[26];
assign s22_g7[25] = s23[25];
assign s22_g7[24] = s23[24];
assign s22_g7[23] = 1'b0;
assign s22_g7[22] = s23[22];
assign s22_g7[21] = s23[21] ^ s23[23];
assign s22_g7[20] = s23[20] ^ s23[23];
assign s22_g7[19] = s23[19] ^ s23[23];
assign s22_g7[18] = s23[18] ^ s23[23];
assign s22_g7[17] = s23[17] ^ s23[23];
assign s22_g7[16] = s23[16];
assign s22_g7[15] = s23[15];
assign s22_g7[14] = s23[14] ^ s23[23];
assign s22_g7[13] = s23[13];
assign s22_g7[12] = s23[12] ^ s23[23];
assign s22_g7[11] = s23[11];
assign s22_g7[10] = s23[10];
assign s22_g7[9]  = s23[9];
assign s22_g7[8]  = s23[8];
assign s22_g7[7]  = s23[7]  ^ s23[23];
assign s22_g7[6]  = s23[6];
assign s22_g7[5]  = s23[5];
assign s22_g7[4]  = s23[4];
assign s22_g7[3]  = s23[3];
assign s22_g7[2]  = s23[2];
assign s22_g7[1]  = s23[1];
assign s22_g7[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s22_g8[31] = s23[31];
assign s22_g8[30] = s23[30];
assign s22_g8[29] = s23[29];
assign s22_g8[28] = s23[28];
assign s22_g8[27] = s23[27];
assign s22_g8[26] = s23[26];
assign s22_g8[25] = s23[25];
assign s22_g8[24] = s23[24];
assign s22_g8[23] = 1'b0;
assign s22_g8[22] = s23[22] ^ s23[23];
assign s22_g8[21] = s23[21] ^ s23[23];
assign s22_g8[20] = s23[20];
assign s22_g8[19] = s23[19];
assign s22_g8[18] = s23[18];
assign s22_g8[17] = s23[17] ^ s23[23];
assign s22_g8[16] = s23[16];
assign s22_g8[15] = s23[15] ^ s23[23];
assign s22_g8[14] = s23[14];
assign s22_g8[13] = s23[13] ^ s23[23];
assign s22_g8[12] = s23[12];
assign s22_g8[11] = s23[11] ^ s23[23];
assign s22_g8[10] = s23[10];
assign s22_g8[9]  = s23[9];
assign s22_g8[8]  = s23[8]  ^ s23[23];
assign s22_g8[7]  = s23[7]  ^ s23[23];
assign s22_g8[6]  = s23[6];
assign s22_g8[5]  = s23[5];
assign s22_g8[4]  = s23[4];
assign s22_g8[3]  = s23[3];
assign s22_g8[2]  = s23[2];
assign s22_g8[1]  = s23[1];
assign s22_g8[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s22_g9[31] = s23[31];
assign s22_g9[30] = s23[30];
assign s22_g9[29] = s23[29];
assign s22_g9[28] = s23[28];
assign s22_g9[27] = s23[27];
assign s22_g9[26] = s23[26];
assign s22_g9[25] = s23[25];
assign s22_g9[24] = s23[24];
assign s22_g9[23] = 1'b0;
assign s22_g9[22] = s23[22];
assign s22_g9[21] = s23[21] ^ s23[23];
assign s22_g9[20] = s23[20] ^ s23[23];
assign s22_g9[19] = s23[19] ^ s23[23];
assign s22_g9[18] = s23[18] ^ s23[23];
assign s22_g9[17] = s23[17] ^ s23[23];
assign s22_g9[16] = s23[16];
assign s22_g9[15] = s23[15] ^ s23[23];
assign s22_g9[14] = s23[14] ^ s23[23];
assign s22_g9[13] = s23[13] ^ s23[23];
assign s22_g9[12] = s23[12];
assign s22_g9[11] = s23[11];
assign s22_g9[10] = s23[10];
assign s22_g9[9]  = s23[9]  ^ s23[23];
assign s22_g9[8]  = s23[8];
assign s22_g9[7]  = s23[7]  ^ s23[23];
assign s22_g9[6]  = s23[6];
assign s22_g9[5]  = s23[5];
assign s22_g9[4]  = s23[4];
assign s22_g9[3]  = s23[3];
assign s22_g9[2]  = s23[2];
assign s22_g9[1]  = s23[1];
assign s22_g9[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s22_g10[31] = s23[31];
assign s22_g10[30] = s23[30];
assign s22_g10[29] = s23[29];
assign s22_g10[28] = s23[28];
assign s22_g10[27] = s23[27];
assign s22_g10[26] = s23[26];
assign s22_g10[25] = s23[25];
assign s22_g10[24] = s23[24];
assign s22_g10[23] = 1'b0;
assign s22_g10[22] = s23[22];
assign s22_g10[21] = s23[21];
assign s22_g10[20] = s23[20];
assign s22_g10[19] = s23[19];
assign s22_g10[18] = s23[18] ^ s23[23];
assign s22_g10[17] = s23[17] ^ s23[23];
assign s22_g10[16] = s23[16];
assign s22_g10[15] = s23[15] ^ s23[23];
assign s22_g10[14] = s23[14] ^ s23[23];
assign s22_g10[13] = s23[13];
assign s22_g10[12] = s23[12];
assign s22_g10[11] = s23[11];
assign s22_g10[10] = s23[10];
assign s22_g10[9]  = s23[9];
assign s22_g10[8]  = s23[8]  ^ s23[23];
assign s22_g10[7]  = s23[7]  ^ s23[23];
assign s22_g10[6]  = s23[6];
assign s22_g10[5]  = s23[5];
assign s22_g10[4]  = s23[4];
assign s22_g10[3]  = s23[3];
assign s22_g10[2]  = s23[2];
assign s22_g10[1]  = s23[1];
assign s22_g10[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s22_g11[31] = s23[31];
assign s22_g11[30] = s23[30];
assign s22_g11[29] = s23[29];
assign s22_g11[28] = s23[28];
assign s22_g11[27] = s23[27];
assign s22_g11[26] = s23[26];
assign s22_g11[25] = s23[25];
assign s22_g11[24] = s23[24];
assign s22_g11[23] = 1'b0;
assign s22_g11[22] = s23[22] ^ s23[23];
assign s22_g11[21] = s23[21];
assign s22_g11[20] = s23[20] ^ s23[23];
assign s22_g11[19] = s23[19] ^ s23[23];
assign s22_g11[18] = s23[18];
assign s22_g11[17] = s23[17];
assign s22_g11[16] = s23[16] ^ s23[23];
assign s22_g11[15] = s23[15];
assign s22_g11[14] = s23[14] ^ s23[23];
assign s22_g11[13] = s23[13] ^ s23[23];
assign s22_g11[12] = s23[12] ^ s23[23];
assign s22_g11[11] = s23[11];
assign s22_g11[10] = s23[10] ^ s23[23];
assign s22_g11[9]  = s23[9];
assign s22_g11[8]  = s23[8]  ^ s23[23];
assign s22_g11[7]  = s23[7]  ^ s23[23];
assign s22_g11[6]  = s23[6];
assign s22_g11[5]  = s23[5];
assign s22_g11[4]  = s23[4];
assign s22_g11[3]  = s23[3];
assign s22_g11[2]  = s23[2];
assign s22_g11[1]  = s23[1];
assign s22_g11[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s22_g12[31] = s23[31];
assign s22_g12[30] = s23[30];
assign s22_g12[29] = s23[29];
assign s22_g12[28] = s23[28];
assign s22_g12[27] = s23[27];
assign s22_g12[26] = s23[26];
assign s22_g12[25] = s23[25];
assign s22_g12[24] = s23[24];
assign s22_g12[23] = 1'b0;
assign s22_g12[22] = s23[22] ^ s23[23];
assign s22_g12[21] = s23[21] ^ s23[23];
assign s22_g12[20] = s23[20];
assign s22_g12[19] = s23[19] ^ s23[23];
assign s22_g12[18] = s23[18];
assign s22_g12[17] = s23[17] ^ s23[23];
assign s22_g12[16] = s23[16];
assign s22_g12[15] = s23[15] ^ s23[23];
assign s22_g12[14] = s23[14];
assign s22_g12[13] = s23[13];
assign s22_g12[12] = s23[12] ^ s23[23];
assign s22_g12[11] = s23[11];
assign s22_g12[10] = s23[10] ^ s23[23];
assign s22_g12[9]  = s23[9]  ^ s23[23];
assign s22_g12[8]  = s23[8]  ^ s23[23];
assign s22_g12[7]  = s23[7]  ^ s23[23];
assign s22_g12[6]  = s23[6];
assign s22_g12[5]  = s23[5];
assign s22_g12[4]  = s23[4];
assign s22_g12[3]  = s23[3];
assign s22_g12[2]  = s23[2];
assign s22_g12[1]  = s23[1];
assign s22_g12[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s22_g13[31] = s23[31];
assign s22_g13[30] = s23[30];
assign s22_g13[29] = s23[29];
assign s22_g13[28] = s23[28];
assign s22_g13[27] = s23[27];
assign s22_g13[26] = s23[26];
assign s22_g13[25] = s23[25];
assign s22_g13[24] = s23[24];
assign s22_g13[23] = 1'b0;
assign s22_g13[22] = s23[22] ^ s23[23];
assign s22_g13[21] = s23[21];
assign s22_g13[20] = s23[20];
assign s22_g13[19] = s23[19] ^ s23[23];
assign s22_g13[18] = s23[18] ^ s23[23];
assign s22_g13[17] = s23[17] ^ s23[23];
assign s22_g13[16] = s23[16] ^ s23[23];
assign s22_g13[15] = s23[15] ^ s23[23];
assign s22_g13[14] = s23[14] ^ s23[23];
assign s22_g13[13] = s23[13];
assign s22_g13[12] = s23[12] ^ s23[23];
assign s22_g13[11] = s23[11] ^ s23[23];
assign s22_g13[10] = s23[10];
assign s22_g13[9]  = s23[9]  ^ s23[23];
assign s22_g13[8]  = s23[8]  ^ s23[23];
assign s22_g13[7]  = s23[7]  ^ s23[23];
assign s22_g13[6]  = s23[6];
assign s22_g13[5]  = s23[5];
assign s22_g13[4]  = s23[4];
assign s22_g13[3]  = s23[3];
assign s22_g13[2]  = s23[2];
assign s22_g13[1]  = s23[1];
assign s22_g13[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s22_g14[31] = s23[31];
assign s22_g14[30] = s23[30];
assign s22_g14[29] = s23[29];
assign s22_g14[28] = s23[28];
assign s22_g14[27] = s23[27];
assign s22_g14[26] = s23[26];
assign s22_g14[25] = s23[25];
assign s22_g14[24] = s23[24];
assign s22_g14[23] = 1'b0;
assign s22_g14[22] = s23[22];
assign s22_g14[21] = s23[21] ^ s23[23];
assign s22_g14[20] = s23[20];
assign s22_g14[19] = s23[19];
assign s22_g14[18] = s23[18];
assign s22_g14[17] = s23[17] ^ s23[23];
assign s22_g14[16] = s23[16];
assign s22_g14[15] = s23[15];
assign s22_g14[14] = s23[14] ^ s23[23];
assign s22_g14[13] = s23[13] ^ s23[23];
assign s22_g14[12] = s23[12] ^ s23[23];
assign s22_g14[11] = s23[11];
assign s22_g14[10] = s23[10];
assign s22_g14[9]  = s23[9];
assign s22_g14[8]  = s23[8];
assign s22_g14[7]  = s23[7]  ^ s23[23];
assign s22_g14[6]  = s23[6];
assign s22_g14[5]  = s23[5];
assign s22_g14[4]  = s23[4];
assign s22_g14[3]  = s23[3];
assign s22_g14[2]  = s23[2];
assign s22_g14[1]  = s23[1];
assign s22_g14[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s22_g15[31] = s23[31];
assign s22_g15[30] = s23[30];
assign s22_g15[29] = s23[29];
assign s22_g15[28] = s23[28];
assign s22_g15[27] = s23[27];
assign s22_g15[26] = s23[26];
assign s22_g15[25] = s23[25];
assign s22_g15[24] = s23[24];
assign s22_g15[23] = 1'b0;
assign s22_g15[22] = s23[22] ^ s23[23];
assign s22_g15[21] = s23[21] ^ s23[23];
assign s22_g15[20] = s23[20] ^ s23[23];
assign s22_g15[19] = s23[19] ^ s23[23];
assign s22_g15[18] = s23[18];
assign s22_g15[17] = s23[17];
assign s22_g15[16] = s23[16];
assign s22_g15[15] = s23[15];
assign s22_g15[14] = s23[14];
assign s22_g15[13] = s23[13] ^ s23[23];
assign s22_g15[12] = s23[12] ^ s23[23];
assign s22_g15[11] = s23[11];
assign s22_g15[10] = s23[10] ^ s23[23];
assign s22_g15[9]  = s23[9];
assign s22_g15[8]  = s23[8];
assign s22_g15[7]  = s23[7]  ^ s23[23];
assign s22_g15[6]  = s23[6];
assign s22_g15[5]  = s23[5];
assign s22_g15[4]  = s23[4];
assign s22_g15[3]  = s23[3];
assign s22_g15[2]  = s23[2];
assign s22_g15[1]  = s23[1];
assign s22_g15[0]  = s23[0];

///////////////////////////////////////////////////////////////////////////
// Stage 23 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s22 =
    (poly_sel == 4'd0)  ? s22_g0  :
    (poly_sel == 4'd1)  ? s22_g1  :
    (poly_sel == 4'd2)  ? s22_g2  :
    (poly_sel == 4'd3)  ? s22_g3  :
    (poly_sel == 4'd4)  ? s22_g4  :
    (poly_sel == 4'd5)  ? s22_g5  :
    (poly_sel == 4'd6)  ? s22_g6  :
    (poly_sel == 4'd7)  ? s22_g7  :
    (poly_sel == 4'd8)  ? s22_g8  :
    (poly_sel == 4'd9)  ? s22_g9  :
    (poly_sel == 4'd10) ? s22_g10 :
    (poly_sel == 4'd11) ? s22_g11 :
    (poly_sel == 4'd12) ? s22_g12 :
    (poly_sel == 4'd13) ? s22_g13 :
    (poly_sel == 4'd14) ? s22_g14 :
                          s22_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 22 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s21_g0;
wire [31:0] s21_g1;
wire [31:0] s21_g2;
wire [31:0] s21_g3;
wire [31:0] s21_g4;
wire [31:0] s21_g5;
wire [31:0] s21_g6;
wire [31:0] s21_g7;
wire [31:0] s21_g8;
wire [31:0] s21_g9;
wire [31:0] s21_g10;
wire [31:0] s21_g11;
wire [31:0] s21_g12;
wire [31:0] s21_g13;
wire [31:0] s21_g14;
wire [31:0] s21_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s21_g0[31] = s22[31];
assign s21_g0[30] = s22[30];
assign s21_g0[29] = s22[29];
assign s21_g0[28] = s22[28];
assign s21_g0[27] = s22[27];
assign s21_g0[26] = s22[26];
assign s21_g0[25] = s22[25];
assign s21_g0[24] = s22[24];
assign s21_g0[23] = s22[23];
assign s21_g0[22] = 1'b0;
assign s21_g0[21] = s22[21];
assign s21_g0[20] = s22[20];
assign s21_g0[19] = s22[19] ^ s22[22];
assign s21_g0[18] = s22[18] ^ s22[22];
assign s21_g0[17] = s22[17];
assign s21_g0[16] = s22[16] ^ s22[22];
assign s21_g0[15] = s22[15];
assign s21_g0[14] = s22[14] ^ s22[22];
assign s21_g0[13] = s22[13] ^ s22[22];
assign s21_g0[12] = s22[12] ^ s22[22];
assign s21_g0[11] = s22[11];
assign s21_g0[10] = s22[10];
assign s21_g0[9]  = s22[9]  ^ s22[22];
assign s21_g0[8]  = s22[8];
assign s21_g0[7]  = s22[7];
assign s21_g0[6]  = s22[6]  ^ s22[22];
assign s21_g0[5]  = s22[5];
assign s21_g0[4]  = s22[4];
assign s21_g0[3]  = s22[3];
assign s21_g0[2]  = s22[2];
assign s21_g0[1]  = s22[1];
assign s21_g0[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s21_g1[31] = s22[31];
assign s21_g1[30] = s22[30];
assign s21_g1[29] = s22[29];
assign s21_g1[28] = s22[28];
assign s21_g1[27] = s22[27];
assign s21_g1[26] = s22[26];
assign s21_g1[25] = s22[25];
assign s21_g1[24] = s22[24];
assign s21_g1[23] = s22[23];
assign s21_g1[22] = 1'b0;
assign s21_g1[21] = s22[21] ^ s22[22];
assign s21_g1[20] = s22[20];
assign s21_g1[19] = s22[19];
assign s21_g1[18] = s22[18] ^ s22[22];
assign s21_g1[17] = s22[17];
assign s21_g1[16] = s22[16] ^ s22[22];
assign s21_g1[15] = s22[15];
assign s21_g1[14] = s22[14] ^ s22[22];
assign s21_g1[13] = s22[13];
assign s21_g1[12] = s22[12];
assign s21_g1[11] = s22[11] ^ s22[22];
assign s21_g1[10] = s22[10];
assign s21_g1[9]  = s22[9]  ^ s22[22];
assign s21_g1[8]  = s22[8];
assign s21_g1[7]  = s22[7]  ^ s22[22];
assign s21_g1[6]  = s22[6]  ^ s22[22];
assign s21_g1[5]  = s22[5];
assign s21_g1[4]  = s22[4];
assign s21_g1[3]  = s22[3];
assign s21_g1[2]  = s22[2];
assign s21_g1[1]  = s22[1];
assign s21_g1[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s21_g2[31] = s22[31];
assign s21_g2[30] = s22[30];
assign s21_g2[29] = s22[29];
assign s21_g2[28] = s22[28];
assign s21_g2[27] = s22[27];
assign s21_g2[26] = s22[26];
assign s21_g2[25] = s22[25];
assign s21_g2[24] = s22[24];
assign s21_g2[23] = s22[23];
assign s21_g2[22] = 1'b0;
assign s21_g2[21] = s22[21] ^ s22[22];
assign s21_g2[20] = s22[20] ^ s22[22];
assign s21_g2[19] = s22[19];
assign s21_g2[18] = s22[18] ^ s22[22];
assign s21_g2[17] = s22[17];
assign s21_g2[16] = s22[16] ^ s22[22];
assign s21_g2[15] = s22[15];
assign s21_g2[14] = s22[14];
assign s21_g2[13] = s22[13] ^ s22[22];
assign s21_g2[12] = s22[12];
assign s21_g2[11] = s22[11] ^ s22[22];
assign s21_g2[10] = s22[10] ^ s22[22];
assign s21_g2[9]  = s22[9];
assign s21_g2[8]  = s22[8];
assign s21_g2[7]  = s22[7];
assign s21_g2[6]  = s22[6]  ^ s22[22];
assign s21_g2[5]  = s22[5];
assign s21_g2[4]  = s22[4];
assign s21_g2[3]  = s22[3];
assign s21_g2[2]  = s22[2];
assign s21_g2[1]  = s22[1];
assign s21_g2[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s21_g3[31] = s22[31];
assign s21_g3[30] = s22[30];
assign s21_g3[29] = s22[29];
assign s21_g3[28] = s22[28];
assign s21_g3[27] = s22[27];
assign s21_g3[26] = s22[26];
assign s21_g3[25] = s22[25];
assign s21_g3[24] = s22[24];
assign s21_g3[23] = s22[23];
assign s21_g3[22] = 1'b0;
assign s21_g3[21] = s22[21];
assign s21_g3[20] = s22[20] ^ s22[22];
assign s21_g3[19] = s22[19];
assign s21_g3[18] = s22[18];
assign s21_g3[17] = s22[17] ^ s22[22];
assign s21_g3[16] = s22[16];
assign s21_g3[15] = s22[15] ^ s22[22];
assign s21_g3[14] = s22[14];
assign s21_g3[13] = s22[13] ^ s22[22];
assign s21_g3[12] = s22[12];
assign s21_g3[11] = s22[11] ^ s22[22];
assign s21_g3[10] = s22[10] ^ s22[22];
assign s21_g3[9]  = s22[9];
assign s21_g3[8]  = s22[8]  ^ s22[22];
assign s21_g3[7]  = s22[7];
assign s21_g3[6]  = s22[6]  ^ s22[22];
assign s21_g3[5]  = s22[5];
assign s21_g3[4]  = s22[4];
assign s21_g3[3]  = s22[3];
assign s21_g3[2]  = s22[2];
assign s21_g3[1]  = s22[1];
assign s21_g3[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s21_g4[31] = s22[31];
assign s21_g4[30] = s22[30];
assign s21_g4[29] = s22[29];
assign s21_g4[28] = s22[28];
assign s21_g4[27] = s22[27];
assign s21_g4[26] = s22[26];
assign s21_g4[25] = s22[25];
assign s21_g4[24] = s22[24];
assign s21_g4[23] = s22[23];
assign s21_g4[22] = 1'b0;
assign s21_g4[21] = s22[21] ^ s22[22];
assign s21_g4[20] = s22[20];
assign s21_g4[19] = s22[19] ^ s22[22];
assign s21_g4[18] = s22[18];
assign s21_g4[17] = s22[17];
assign s21_g4[16] = s22[16];
assign s21_g4[15] = s22[15] ^ s22[22];
assign s21_g4[14] = s22[14];
assign s21_g4[13] = s22[13] ^ s22[22];
assign s21_g4[12] = s22[12];
assign s21_g4[11] = s22[11];
assign s21_g4[10] = s22[10] ^ s22[22];
assign s21_g4[9]  = s22[9];
assign s21_g4[8]  = s22[8];
assign s21_g4[7]  = s22[7];
assign s21_g4[6]  = s22[6]  ^ s22[22];
assign s21_g4[5]  = s22[5];
assign s21_g4[4]  = s22[4];
assign s21_g4[3]  = s22[3];
assign s21_g4[2]  = s22[2];
assign s21_g4[1]  = s22[1];
assign s21_g4[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s21_g5[31] = s22[31];
assign s21_g5[30] = s22[30];
assign s21_g5[29] = s22[29];
assign s21_g5[28] = s22[28];
assign s21_g5[27] = s22[27];
assign s21_g5[26] = s22[26];
assign s21_g5[25] = s22[25];
assign s21_g5[24] = s22[24];
assign s21_g5[23] = s22[23];
assign s21_g5[22] = 1'b0;
assign s21_g5[21] = s22[21];
assign s21_g5[20] = s22[20] ^ s22[22];
assign s21_g5[19] = s22[19] ^ s22[22];
assign s21_g5[18] = s22[18] ^ s22[22];
assign s21_g5[17] = s22[17] ^ s22[22];
assign s21_g5[16] = s22[16] ^ s22[22];
assign s21_g5[15] = s22[15] ^ s22[22];
assign s21_g5[14] = s22[14];
assign s21_g5[13] = s22[13] ^ s22[22];
assign s21_g5[12] = s22[12] ^ s22[22];
assign s21_g5[11] = s22[11] ^ s22[22];
assign s21_g5[10] = s22[10];
assign s21_g5[9]  = s22[9]  ^ s22[22];
assign s21_g5[8]  = s22[8]  ^ s22[22];
assign s21_g5[7]  = s22[7];
assign s21_g5[6]  = s22[6]  ^ s22[22];
assign s21_g5[5]  = s22[5];
assign s21_g5[4]  = s22[4];
assign s21_g5[3]  = s22[3];
assign s21_g5[2]  = s22[2];
assign s21_g5[1]  = s22[1];
assign s21_g5[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s21_g6[31] = s22[31];
assign s21_g6[30] = s22[30];
assign s21_g6[29] = s22[29];
assign s21_g6[28] = s22[28];
assign s21_g6[27] = s22[27];
assign s21_g6[26] = s22[26];
assign s21_g6[25] = s22[25];
assign s21_g6[24] = s22[24];
assign s21_g6[23] = s22[23];
assign s21_g6[22] = 1'b0;
assign s21_g6[21] = s22[21] ^ s22[22];
assign s21_g6[20] = s22[20];
assign s21_g6[19] = s22[19] ^ s22[22];
assign s21_g6[18] = s22[18];
assign s21_g6[17] = s22[17];
assign s21_g6[16] = s22[16];
assign s21_g6[15] = s22[15] ^ s22[22];
assign s21_g6[14] = s22[14] ^ s22[22];
assign s21_g6[13] = s22[13];
assign s21_g6[12] = s22[12];
assign s21_g6[11] = s22[11];
assign s21_g6[10] = s22[10] ^ s22[22];
assign s21_g6[9]  = s22[9]  ^ s22[22];
assign s21_g6[8]  = s22[8];
assign s21_g6[7]  = s22[7]  ^ s22[22];
assign s21_g6[6]  = s22[6]  ^ s22[22];
assign s21_g6[5]  = s22[5];
assign s21_g6[4]  = s22[4];
assign s21_g6[3]  = s22[3];
assign s21_g6[2]  = s22[2];
assign s21_g6[1]  = s22[1];
assign s21_g6[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s21_g7[31] = s22[31];
assign s21_g7[30] = s22[30];
assign s21_g7[29] = s22[29];
assign s21_g7[28] = s22[28];
assign s21_g7[27] = s22[27];
assign s21_g7[26] = s22[26];
assign s21_g7[25] = s22[25];
assign s21_g7[24] = s22[24];
assign s21_g7[23] = s22[23];
assign s21_g7[22] = 1'b0;
assign s21_g7[21] = s22[21];
assign s21_g7[20] = s22[20] ^ s22[22];
assign s21_g7[19] = s22[19] ^ s22[22];
assign s21_g7[18] = s22[18] ^ s22[22];
assign s21_g7[17] = s22[17] ^ s22[22];
assign s21_g7[16] = s22[16] ^ s22[22];
assign s21_g7[15] = s22[15];
assign s21_g7[14] = s22[14];
assign s21_g7[13] = s22[13] ^ s22[22];
assign s21_g7[12] = s22[12];
assign s21_g7[11] = s22[11] ^ s22[22];
assign s21_g7[10] = s22[10];
assign s21_g7[9]  = s22[9];
assign s21_g7[8]  = s22[8];
assign s21_g7[7]  = s22[7];
assign s21_g7[6]  = s22[6]  ^ s22[22];
assign s21_g7[5]  = s22[5];
assign s21_g7[4]  = s22[4];
assign s21_g7[3]  = s22[3];
assign s21_g7[2]  = s22[2];
assign s21_g7[1]  = s22[1];
assign s21_g7[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s21_g8[31] = s22[31];
assign s21_g8[30] = s22[30];
assign s21_g8[29] = s22[29];
assign s21_g8[28] = s22[28];
assign s21_g8[27] = s22[27];
assign s21_g8[26] = s22[26];
assign s21_g8[25] = s22[25];
assign s21_g8[24] = s22[24];
assign s21_g8[23] = s22[23];
assign s21_g8[22] = 1'b0;
assign s21_g8[21] = s22[21] ^ s22[22];
assign s21_g8[20] = s22[20] ^ s22[22];
assign s21_g8[19] = s22[19];
assign s21_g8[18] = s22[18];
assign s21_g8[17] = s22[17];
assign s21_g8[16] = s22[16] ^ s22[22];
assign s21_g8[15] = s22[15];
assign s21_g8[14] = s22[14] ^ s22[22];
assign s21_g8[13] = s22[13];
assign s21_g8[12] = s22[12] ^ s22[22];
assign s21_g8[11] = s22[11];
assign s21_g8[10] = s22[10] ^ s22[22];
assign s21_g8[9]  = s22[9];
assign s21_g8[8]  = s22[8];
assign s21_g8[7]  = s22[7]  ^ s22[22];
assign s21_g8[6]  = s22[6]  ^ s22[22];
assign s21_g8[5]  = s22[5];
assign s21_g8[4]  = s22[4];
assign s21_g8[3]  = s22[3];
assign s21_g8[2]  = s22[2];
assign s21_g8[1]  = s22[1];
assign s21_g8[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s21_g9[31] = s22[31];
assign s21_g9[30] = s22[30];
assign s21_g9[29] = s22[29];
assign s21_g9[28] = s22[28];
assign s21_g9[27] = s22[27];
assign s21_g9[26] = s22[26];
assign s21_g9[25] = s22[25];
assign s21_g9[24] = s22[24];
assign s21_g9[23] = s22[23];
assign s21_g9[22] = 1'b0;
assign s21_g9[21] = s22[21];
assign s21_g9[20] = s22[20] ^ s22[22];
assign s21_g9[19] = s22[19] ^ s22[22];
assign s21_g9[18] = s22[18] ^ s22[22];
assign s21_g9[17] = s22[17] ^ s22[22];
assign s21_g9[16] = s22[16] ^ s22[22];
assign s21_g9[15] = s22[15];
assign s21_g9[14] = s22[14] ^ s22[22];
assign s21_g9[13] = s22[13] ^ s22[22];
assign s21_g9[12] = s22[12] ^ s22[22];
assign s21_g9[11] = s22[11];
assign s21_g9[10] = s22[10];
assign s21_g9[9]  = s22[9];
assign s21_g9[8]  = s22[8]  ^ s22[22];
assign s21_g9[7]  = s22[7];
assign s21_g9[6]  = s22[6]  ^ s22[22];
assign s21_g9[5]  = s22[5];
assign s21_g9[4]  = s22[4];
assign s21_g9[3]  = s22[3];
assign s21_g9[2]  = s22[2];
assign s21_g9[1]  = s22[1];
assign s21_g9[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s21_g10[31] = s22[31];
assign s21_g10[30] = s22[30];
assign s21_g10[29] = s22[29];
assign s21_g10[28] = s22[28];
assign s21_g10[27] = s22[27];
assign s21_g10[26] = s22[26];
assign s21_g10[25] = s22[25];
assign s21_g10[24] = s22[24];
assign s21_g10[23] = s22[23];
assign s21_g10[22] = 1'b0;
assign s21_g10[21] = s22[21];
assign s21_g10[20] = s22[20];
assign s21_g10[19] = s22[19];
assign s21_g10[18] = s22[18];
assign s21_g10[17] = s22[17] ^ s22[22];
assign s21_g10[16] = s22[16] ^ s22[22];
assign s21_g10[15] = s22[15];
assign s21_g10[14] = s22[14] ^ s22[22];
assign s21_g10[13] = s22[13] ^ s22[22];
assign s21_g10[12] = s22[12];
assign s21_g10[11] = s22[11];
assign s21_g10[10] = s22[10];
assign s21_g10[9]  = s22[9];
assign s21_g10[8]  = s22[8];
assign s21_g10[7]  = s22[7]  ^ s22[22];
assign s21_g10[6]  = s22[6]  ^ s22[22];
assign s21_g10[5]  = s22[5];
assign s21_g10[4]  = s22[4];
assign s21_g10[3]  = s22[3];
assign s21_g10[2]  = s22[2];
assign s21_g10[1]  = s22[1];
assign s21_g10[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s21_g11[31] = s22[31];
assign s21_g11[30] = s22[30];
assign s21_g11[29] = s22[29];
assign s21_g11[28] = s22[28];
assign s21_g11[27] = s22[27];
assign s21_g11[26] = s22[26];
assign s21_g11[25] = s22[25];
assign s21_g11[24] = s22[24];
assign s21_g11[23] = s22[23];
assign s21_g11[22] = 1'b0;
assign s21_g11[21] = s22[21] ^ s22[22];
assign s21_g11[20] = s22[20];
assign s21_g11[19] = s22[19] ^ s22[22];
assign s21_g11[18] = s22[18] ^ s22[22];
assign s21_g11[17] = s22[17];
assign s21_g11[16] = s22[16];
assign s21_g11[15] = s22[15] ^ s22[22];
assign s21_g11[14] = s22[14];
assign s21_g11[13] = s22[13] ^ s22[22];
assign s21_g11[12] = s22[12] ^ s22[22];
assign s21_g11[11] = s22[11] ^ s22[22];
assign s21_g11[10] = s22[10];
assign s21_g11[9]  = s22[9]  ^ s22[22];
assign s21_g11[8]  = s22[8];
assign s21_g11[7]  = s22[7]  ^ s22[22];
assign s21_g11[6]  = s22[6]  ^ s22[22];
assign s21_g11[5]  = s22[5];
assign s21_g11[4]  = s22[4];
assign s21_g11[3]  = s22[3];
assign s21_g11[2]  = s22[2];
assign s21_g11[1]  = s22[1];
assign s21_g11[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s21_g12[31] = s22[31];
assign s21_g12[30] = s22[30];
assign s21_g12[29] = s22[29];
assign s21_g12[28] = s22[28];
assign s21_g12[27] = s22[27];
assign s21_g12[26] = s22[26];
assign s21_g12[25] = s22[25];
assign s21_g12[24] = s22[24];
assign s21_g12[23] = s22[23];
assign s21_g12[22] = 1'b0;
assign s21_g12[21] = s22[21] ^ s22[22];
assign s21_g12[20] = s22[20] ^ s22[22];
assign s21_g12[19] = s22[19];
assign s21_g12[18] = s22[18] ^ s22[22];
assign s21_g12[17] = s22[17];
assign s21_g12[16] = s22[16] ^ s22[22];
assign s21_g12[15] = s22[15];
assign s21_g12[14] = s22[14] ^ s22[22];
assign s21_g12[13] = s22[13];
assign s21_g12[12] = s22[12];
assign s21_g12[11] = s22[11] ^ s22[22];
assign s21_g12[10] = s22[10];
assign s21_g12[9]  = s22[9]  ^ s22[22];
assign s21_g12[8]  = s22[8]  ^ s22[22];
assign s21_g12[7]  = s22[7]  ^ s22[22];
assign s21_g12[6]  = s22[6]  ^ s22[22];
assign s21_g12[5]  = s22[5];
assign s21_g12[4]  = s22[4];
assign s21_g12[3]  = s22[3];
assign s21_g12[2]  = s22[2];
assign s21_g12[1]  = s22[1];
assign s21_g12[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s21_g13[31] = s22[31];
assign s21_g13[30] = s22[30];
assign s21_g13[29] = s22[29];
assign s21_g13[28] = s22[28];
assign s21_g13[27] = s22[27];
assign s21_g13[26] = s22[26];
assign s21_g13[25] = s22[25];
assign s21_g13[24] = s22[24];
assign s21_g13[23] = s22[23];
assign s21_g13[22] = 1'b0;
assign s21_g13[21] = s22[21] ^ s22[22];
assign s21_g13[20] = s22[20];
assign s21_g13[19] = s22[19];
assign s21_g13[18] = s22[18] ^ s22[22];
assign s21_g13[17] = s22[17] ^ s22[22];
assign s21_g13[16] = s22[16] ^ s22[22];
assign s21_g13[15] = s22[15] ^ s22[22];
assign s21_g13[14] = s22[14] ^ s22[22];
assign s21_g13[13] = s22[13] ^ s22[22];
assign s21_g13[12] = s22[12];
assign s21_g13[11] = s22[11] ^ s22[22];
assign s21_g13[10] = s22[10] ^ s22[22];
assign s21_g13[9]  = s22[9];
assign s21_g13[8]  = s22[8]  ^ s22[22];
assign s21_g13[7]  = s22[7]  ^ s22[22];
assign s21_g13[6]  = s22[6]  ^ s22[22];
assign s21_g13[5]  = s22[5];
assign s21_g13[4]  = s22[4];
assign s21_g13[3]  = s22[3];
assign s21_g13[2]  = s22[2];
assign s21_g13[1]  = s22[1];
assign s21_g13[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s21_g14[31] = s22[31];
assign s21_g14[30] = s22[30];
assign s21_g14[29] = s22[29];
assign s21_g14[28] = s22[28];
assign s21_g14[27] = s22[27];
assign s21_g14[26] = s22[26];
assign s21_g14[25] = s22[25];
assign s21_g14[24] = s22[24];
assign s21_g14[23] = s22[23];
assign s21_g14[22] = 1'b0;
assign s21_g14[21] = s22[21];
assign s21_g14[20] = s22[20] ^ s22[22];
assign s21_g14[19] = s22[19];
assign s21_g14[18] = s22[18];
assign s21_g14[17] = s22[17];
assign s21_g14[16] = s22[16] ^ s22[22];
assign s21_g14[15] = s22[15];
assign s21_g14[14] = s22[14];
assign s21_g14[13] = s22[13] ^ s22[22];
assign s21_g14[12] = s22[12] ^ s22[22];
assign s21_g14[11] = s22[11] ^ s22[22];
assign s21_g14[10] = s22[10];
assign s21_g14[9]  = s22[9];
assign s21_g14[8]  = s22[8];
assign s21_g14[7]  = s22[7];
assign s21_g14[6]  = s22[6]  ^ s22[22];
assign s21_g14[5]  = s22[5];
assign s21_g14[4]  = s22[4];
assign s21_g14[3]  = s22[3];
assign s21_g14[2]  = s22[2];
assign s21_g14[1]  = s22[1];
assign s21_g14[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s21_g15[31] = s22[31];
assign s21_g15[30] = s22[30];
assign s21_g15[29] = s22[29];
assign s21_g15[28] = s22[28];
assign s21_g15[27] = s22[27];
assign s21_g15[26] = s22[26];
assign s21_g15[25] = s22[25];
assign s21_g15[24] = s22[24];
assign s21_g15[23] = s22[23];
assign s21_g15[22] = 1'b0;
assign s21_g15[21] = s22[21] ^ s22[22];
assign s21_g15[20] = s22[20] ^ s22[22];
assign s21_g15[19] = s22[19] ^ s22[22];
assign s21_g15[18] = s22[18] ^ s22[22];
assign s21_g15[17] = s22[17];
assign s21_g15[16] = s22[16];
assign s21_g15[15] = s22[15];
assign s21_g15[14] = s22[14];
assign s21_g15[13] = s22[13];
assign s21_g15[12] = s22[12] ^ s22[22];
assign s21_g15[11] = s22[11] ^ s22[22];
assign s21_g15[10] = s22[10];
assign s21_g15[9]  = s22[9]  ^ s22[22];
assign s21_g15[8]  = s22[8];
assign s21_g15[7]  = s22[7];
assign s21_g15[6]  = s22[6]  ^ s22[22];
assign s21_g15[5]  = s22[5];
assign s21_g15[4]  = s22[4];
assign s21_g15[3]  = s22[3];
assign s21_g15[2]  = s22[2];
assign s21_g15[1]  = s22[1];
assign s21_g15[0]  = s22[0];

///////////////////////////////////////////////////////////////////////////
// Stage 22 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s21 =
    (poly_sel == 4'd0)  ? s21_g0  :
    (poly_sel == 4'd1)  ? s21_g1  :
    (poly_sel == 4'd2)  ? s21_g2  :
    (poly_sel == 4'd3)  ? s21_g3  :
    (poly_sel == 4'd4)  ? s21_g4  :
    (poly_sel == 4'd5)  ? s21_g5  :
    (poly_sel == 4'd6)  ? s21_g6  :
    (poly_sel == 4'd7)  ? s21_g7  :
    (poly_sel == 4'd8)  ? s21_g8  :
    (poly_sel == 4'd9)  ? s21_g9  :
    (poly_sel == 4'd10) ? s21_g10 :
    (poly_sel == 4'd11) ? s21_g11 :
    (poly_sel == 4'd12) ? s21_g12 :
    (poly_sel == 4'd13) ? s21_g13 :
    (poly_sel == 4'd14) ? s21_g14 :
                          s21_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 21 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s20_g0;
wire [31:0] s20_g1;
wire [31:0] s20_g2;
wire [31:0] s20_g3;
wire [31:0] s20_g4;
wire [31:0] s20_g5;
wire [31:0] s20_g6;
wire [31:0] s20_g7;
wire [31:0] s20_g8;
wire [31:0] s20_g9;
wire [31:0] s20_g10;
wire [31:0] s20_g11;
wire [31:0] s20_g12;
wire [31:0] s20_g13;
wire [31:0] s20_g14;
wire [31:0] s20_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s20_g0[31] = s21[31];
assign s20_g0[30] = s21[30];
assign s20_g0[29] = s21[29];
assign s20_g0[28] = s21[28];
assign s20_g0[27] = s21[27];
assign s20_g0[26] = s21[26];
assign s20_g0[25] = s21[25];
assign s20_g0[24] = s21[24];
assign s20_g0[23] = s21[23];
assign s20_g0[22] = s21[22];
assign s20_g0[21] = 1'b0;
assign s20_g0[20] = s21[20];
assign s20_g0[19] = s21[19];
assign s20_g0[18] = s21[18] ^ s21[21];
assign s20_g0[17] = s21[17] ^ s21[21];
assign s20_g0[16] = s21[16];
assign s20_g0[15] = s21[15] ^ s21[21];
assign s20_g0[14] = s21[14];
assign s20_g0[13] = s21[13] ^ s21[21];
assign s20_g0[12] = s21[12] ^ s21[21];
assign s20_g0[11] = s21[11] ^ s21[21];
assign s20_g0[10] = s21[10];
assign s20_g0[9]  = s21[9];
assign s20_g0[8]  = s21[8]  ^ s21[21];
assign s20_g0[7]  = s21[7];
assign s20_g0[6]  = s21[6];
assign s20_g0[5]  = s21[5]  ^ s21[21];
assign s20_g0[4]  = s21[4];
assign s20_g0[3]  = s21[3];
assign s20_g0[2]  = s21[2];
assign s20_g0[1]  = s21[1];
assign s20_g0[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s20_g1[31] = s21[31];
assign s20_g1[30] = s21[30];
assign s20_g1[29] = s21[29];
assign s20_g1[28] = s21[28];
assign s20_g1[27] = s21[27];
assign s20_g1[26] = s21[26];
assign s20_g1[25] = s21[25];
assign s20_g1[24] = s21[24];
assign s20_g1[23] = s21[23];
assign s20_g1[22] = s21[22];
assign s20_g1[21] = 1'b0;
assign s20_g1[20] = s21[20] ^ s21[21];
assign s20_g1[19] = s21[19];
assign s20_g1[18] = s21[18];
assign s20_g1[17] = s21[17] ^ s21[21];
assign s20_g1[16] = s21[16];
assign s20_g1[15] = s21[15] ^ s21[21];
assign s20_g1[14] = s21[14];
assign s20_g1[13] = s21[13] ^ s21[21];
assign s20_g1[12] = s21[12];
assign s20_g1[11] = s21[11];
assign s20_g1[10] = s21[10] ^ s21[21];
assign s20_g1[9]  = s21[9];
assign s20_g1[8]  = s21[8]  ^ s21[21];
assign s20_g1[7]  = s21[7];
assign s20_g1[6]  = s21[6]  ^ s21[21];
assign s20_g1[5]  = s21[5]  ^ s21[21];
assign s20_g1[4]  = s21[4];
assign s20_g1[3]  = s21[3];
assign s20_g1[2]  = s21[2];
assign s20_g1[1]  = s21[1];
assign s20_g1[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s20_g2[31] = s21[31];
assign s20_g2[30] = s21[30];
assign s20_g2[29] = s21[29];
assign s20_g2[28] = s21[28];
assign s20_g2[27] = s21[27];
assign s20_g2[26] = s21[26];
assign s20_g2[25] = s21[25];
assign s20_g2[24] = s21[24];
assign s20_g2[23] = s21[23];
assign s20_g2[22] = s21[22];
assign s20_g2[21] = 1'b0;
assign s20_g2[20] = s21[20] ^ s21[21];
assign s20_g2[19] = s21[19] ^ s21[21];
assign s20_g2[18] = s21[18];
assign s20_g2[17] = s21[17] ^ s21[21];
assign s20_g2[16] = s21[16];
assign s20_g2[15] = s21[15] ^ s21[21];
assign s20_g2[14] = s21[14];
assign s20_g2[13] = s21[13];
assign s20_g2[12] = s21[12] ^ s21[21];
assign s20_g2[11] = s21[11];
assign s20_g2[10] = s21[10] ^ s21[21];
assign s20_g2[9]  = s21[9]  ^ s21[21];
assign s20_g2[8]  = s21[8];
assign s20_g2[7]  = s21[7];
assign s20_g2[6]  = s21[6];
assign s20_g2[5]  = s21[5]  ^ s21[21];
assign s20_g2[4]  = s21[4];
assign s20_g2[3]  = s21[3];
assign s20_g2[2]  = s21[2];
assign s20_g2[1]  = s21[1];
assign s20_g2[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s20_g3[31] = s21[31];
assign s20_g3[30] = s21[30];
assign s20_g3[29] = s21[29];
assign s20_g3[28] = s21[28];
assign s20_g3[27] = s21[27];
assign s20_g3[26] = s21[26];
assign s20_g3[25] = s21[25];
assign s20_g3[24] = s21[24];
assign s20_g3[23] = s21[23];
assign s20_g3[22] = s21[22];
assign s20_g3[21] = 1'b0;
assign s20_g3[20] = s21[20];
assign s20_g3[19] = s21[19] ^ s21[21];
assign s20_g3[18] = s21[18];
assign s20_g3[17] = s21[17];
assign s20_g3[16] = s21[16] ^ s21[21];
assign s20_g3[15] = s21[15];
assign s20_g3[14] = s21[14] ^ s21[21];
assign s20_g3[13] = s21[13];
assign s20_g3[12] = s21[12] ^ s21[21];
assign s20_g3[11] = s21[11];
assign s20_g3[10] = s21[10] ^ s21[21];
assign s20_g3[9]  = s21[9]  ^ s21[21];
assign s20_g3[8]  = s21[8];
assign s20_g3[7]  = s21[7]  ^ s21[21];
assign s20_g3[6]  = s21[6];
assign s20_g3[5]  = s21[5]  ^ s21[21];
assign s20_g3[4]  = s21[4];
assign s20_g3[3]  = s21[3];
assign s20_g3[2]  = s21[2];
assign s20_g3[1]  = s21[1];
assign s20_g3[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s20_g4[31] = s21[31];
assign s20_g4[30] = s21[30];
assign s20_g4[29] = s21[29];
assign s20_g4[28] = s21[28];
assign s20_g4[27] = s21[27];
assign s20_g4[26] = s21[26];
assign s20_g4[25] = s21[25];
assign s20_g4[24] = s21[24];
assign s20_g4[23] = s21[23];
assign s20_g4[22] = s21[22];
assign s20_g4[21] = 1'b0;
assign s20_g4[20] = s21[20] ^ s21[21];
assign s20_g4[19] = s21[19];
assign s20_g4[18] = s21[18] ^ s21[21];
assign s20_g4[17] = s21[17];
assign s20_g4[16] = s21[16];
assign s20_g4[15] = s21[15];
assign s20_g4[14] = s21[14] ^ s21[21];
assign s20_g4[13] = s21[13];
assign s20_g4[12] = s21[12] ^ s21[21];
assign s20_g4[11] = s21[11];
assign s20_g4[10] = s21[10];
assign s20_g4[9]  = s21[9]  ^ s21[21];
assign s20_g4[8]  = s21[8];
assign s20_g4[7]  = s21[7];
assign s20_g4[6]  = s21[6];
assign s20_g4[5]  = s21[5]  ^ s21[21];
assign s20_g4[4]  = s21[4];
assign s20_g4[3]  = s21[3];
assign s20_g4[2]  = s21[2];
assign s20_g4[1]  = s21[1];
assign s20_g4[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s20_g5[31] = s21[31];
assign s20_g5[30] = s21[30];
assign s20_g5[29] = s21[29];
assign s20_g5[28] = s21[28];
assign s20_g5[27] = s21[27];
assign s20_g5[26] = s21[26];
assign s20_g5[25] = s21[25];
assign s20_g5[24] = s21[24];
assign s20_g5[23] = s21[23];
assign s20_g5[22] = s21[22];
assign s20_g5[21] = 1'b0;
assign s20_g5[20] = s21[20];
assign s20_g5[19] = s21[19] ^ s21[21];
assign s20_g5[18] = s21[18] ^ s21[21];
assign s20_g5[17] = s21[17] ^ s21[21];
assign s20_g5[16] = s21[16] ^ s21[21];
assign s20_g5[15] = s21[15] ^ s21[21];
assign s20_g5[14] = s21[14] ^ s21[21];
assign s20_g5[13] = s21[13];
assign s20_g5[12] = s21[12] ^ s21[21];
assign s20_g5[11] = s21[11] ^ s21[21];
assign s20_g5[10] = s21[10] ^ s21[21];
assign s20_g5[9]  = s21[9];
assign s20_g5[8]  = s21[8]  ^ s21[21];
assign s20_g5[7]  = s21[7]  ^ s21[21];
assign s20_g5[6]  = s21[6];
assign s20_g5[5]  = s21[5]  ^ s21[21];
assign s20_g5[4]  = s21[4];
assign s20_g5[3]  = s21[3];
assign s20_g5[2]  = s21[2];
assign s20_g5[1]  = s21[1];
assign s20_g5[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s20_g6[31] = s21[31];
assign s20_g6[30] = s21[30];
assign s20_g6[29] = s21[29];
assign s20_g6[28] = s21[28];
assign s20_g6[27] = s21[27];
assign s20_g6[26] = s21[26];
assign s20_g6[25] = s21[25];
assign s20_g6[24] = s21[24];
assign s20_g6[23] = s21[23];
assign s20_g6[22] = s21[22];
assign s20_g6[21] = 1'b0;
assign s20_g6[20] = s21[20] ^ s21[21];
assign s20_g6[19] = s21[19];
assign s20_g6[18] = s21[18] ^ s21[21];
assign s20_g6[17] = s21[17];
assign s20_g6[16] = s21[16];
assign s20_g6[15] = s21[15];
assign s20_g6[14] = s21[14] ^ s21[21];
assign s20_g6[13] = s21[13] ^ s21[21];
assign s20_g6[12] = s21[12];
assign s20_g6[11] = s21[11];
assign s20_g6[10] = s21[10];
assign s20_g6[9]  = s21[9]  ^ s21[21];
assign s20_g6[8]  = s21[8]  ^ s21[21];
assign s20_g6[7]  = s21[7];
assign s20_g6[6]  = s21[6]  ^ s21[21];
assign s20_g6[5]  = s21[5]  ^ s21[21];
assign s20_g6[4]  = s21[4];
assign s20_g6[3]  = s21[3];
assign s20_g6[2]  = s21[2];
assign s20_g6[1]  = s21[1];
assign s20_g6[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s20_g7[31] = s21[31];
assign s20_g7[30] = s21[30];
assign s20_g7[29] = s21[29];
assign s20_g7[28] = s21[28];
assign s20_g7[27] = s21[27];
assign s20_g7[26] = s21[26];
assign s20_g7[25] = s21[25];
assign s20_g7[24] = s21[24];
assign s20_g7[23] = s21[23];
assign s20_g7[22] = s21[22];
assign s20_g7[21] = 1'b0;
assign s20_g7[20] = s21[20];
assign s20_g7[19] = s21[19] ^ s21[21];
assign s20_g7[18] = s21[18] ^ s21[21];
assign s20_g7[17] = s21[17] ^ s21[21];
assign s20_g7[16] = s21[16] ^ s21[21];
assign s20_g7[15] = s21[15] ^ s21[21];
assign s20_g7[14] = s21[14];
assign s20_g7[13] = s21[13];
assign s20_g7[12] = s21[12] ^ s21[21];
assign s20_g7[11] = s21[11];
assign s20_g7[10] = s21[10] ^ s21[21];
assign s20_g7[9]  = s21[9];
assign s20_g7[8]  = s21[8];
assign s20_g7[7]  = s21[7];
assign s20_g7[6]  = s21[6];
assign s20_g7[5]  = s21[5]  ^ s21[21];
assign s20_g7[4]  = s21[4];
assign s20_g7[3]  = s21[3];
assign s20_g7[2]  = s21[2];
assign s20_g7[1]  = s21[1];
assign s20_g7[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s20_g8[31] = s21[31];
assign s20_g8[30] = s21[30];
assign s20_g8[29] = s21[29];
assign s20_g8[28] = s21[28];
assign s20_g8[27] = s21[27];
assign s20_g8[26] = s21[26];
assign s20_g8[25] = s21[25];
assign s20_g8[24] = s21[24];
assign s20_g8[23] = s21[23];
assign s20_g8[22] = s21[22];
assign s20_g8[21] = 1'b0;
assign s20_g8[20] = s21[20] ^ s21[21];
assign s20_g8[19] = s21[19] ^ s21[21];
assign s20_g8[18] = s21[18];
assign s20_g8[17] = s21[17];
assign s20_g8[16] = s21[16];
assign s20_g8[15] = s21[15] ^ s21[21];
assign s20_g8[14] = s21[14];
assign s20_g8[13] = s21[13] ^ s21[21];
assign s20_g8[12] = s21[12];
assign s20_g8[11] = s21[11] ^ s21[21];
assign s20_g8[10] = s21[10];
assign s20_g8[9]  = s21[9]  ^ s21[21];
assign s20_g8[8]  = s21[8];
assign s20_g8[7]  = s21[7];
assign s20_g8[6]  = s21[6]  ^ s21[21];
assign s20_g8[5]  = s21[5]  ^ s21[21];
assign s20_g8[4]  = s21[4];
assign s20_g8[3]  = s21[3];
assign s20_g8[2]  = s21[2];
assign s20_g8[1]  = s21[1];
assign s20_g8[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s20_g9[31] = s21[31];
assign s20_g9[30] = s21[30];
assign s20_g9[29] = s21[29];
assign s20_g9[28] = s21[28];
assign s20_g9[27] = s21[27];
assign s20_g9[26] = s21[26];
assign s20_g9[25] = s21[25];
assign s20_g9[24] = s21[24];
assign s20_g9[23] = s21[23];
assign s20_g9[22] = s21[22];
assign s20_g9[21] = 1'b0;
assign s20_g9[20] = s21[20];
assign s20_g9[19] = s21[19] ^ s21[21];
assign s20_g9[18] = s21[18] ^ s21[21];
assign s20_g9[17] = s21[17] ^ s21[21];
assign s20_g9[16] = s21[16] ^ s21[21];
assign s20_g9[15] = s21[15] ^ s21[21];
assign s20_g9[14] = s21[14];
assign s20_g9[13] = s21[13] ^ s21[21];
assign s20_g9[12] = s21[12] ^ s21[21];
assign s20_g9[11] = s21[11] ^ s21[21];
assign s20_g9[10] = s21[10];
assign s20_g9[9]  = s21[9];
assign s20_g9[8]  = s21[8];
assign s20_g9[7]  = s21[7]  ^ s21[21];
assign s20_g9[6]  = s21[6];
assign s20_g9[5]  = s21[5]  ^ s21[21];
assign s20_g9[4]  = s21[4];
assign s20_g9[3]  = s21[3];
assign s20_g9[2]  = s21[2];
assign s20_g9[1]  = s21[1];
assign s20_g9[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s20_g10[31] = s21[31];
assign s20_g10[30] = s21[30];
assign s20_g10[29] = s21[29];
assign s20_g10[28] = s21[28];
assign s20_g10[27] = s21[27];
assign s20_g10[26] = s21[26];
assign s20_g10[25] = s21[25];
assign s20_g10[24] = s21[24];
assign s20_g10[23] = s21[23];
assign s20_g10[22] = s21[22];
assign s20_g10[21] = 1'b0;
assign s20_g10[20] = s21[20];
assign s20_g10[19] = s21[19];
assign s20_g10[18] = s21[18];
assign s20_g10[17] = s21[17];
assign s20_g10[16] = s21[16] ^ s21[21];
assign s20_g10[15] = s21[15] ^ s21[21];
assign s20_g10[14] = s21[14];
assign s20_g10[13] = s21[13] ^ s21[21];
assign s20_g10[12] = s21[12] ^ s21[21];
assign s20_g10[11] = s21[11];
assign s20_g10[10] = s21[10];
assign s20_g10[9]  = s21[9];
assign s20_g10[8]  = s21[8];
assign s20_g10[7]  = s21[7];
assign s20_g10[6]  = s21[6]  ^ s21[21];
assign s20_g10[5]  = s21[5]  ^ s21[21];
assign s20_g10[4]  = s21[4];
assign s20_g10[3]  = s21[3];
assign s20_g10[2]  = s21[2];
assign s20_g10[1]  = s21[1];
assign s20_g10[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s20_g11[31] = s21[31];
assign s20_g11[30] = s21[30];
assign s20_g11[29] = s21[29];
assign s20_g11[28] = s21[28];
assign s20_g11[27] = s21[27];
assign s20_g11[26] = s21[26];
assign s20_g11[25] = s21[25];
assign s20_g11[24] = s21[24];
assign s20_g11[23] = s21[23];
assign s20_g11[22] = s21[22];
assign s20_g11[21] = 1'b0;
assign s20_g11[20] = s21[20] ^ s21[21];
assign s20_g11[19] = s21[19];
assign s20_g11[18] = s21[18] ^ s21[21];
assign s20_g11[17] = s21[17] ^ s21[21];
assign s20_g11[16] = s21[16];
assign s20_g11[15] = s21[15];
assign s20_g11[14] = s21[14] ^ s21[21];
assign s20_g11[13] = s21[13];
assign s20_g11[12] = s21[12] ^ s21[21];
assign s20_g11[11] = s21[11] ^ s21[21];
assign s20_g11[10] = s21[10] ^ s21[21];
assign s20_g11[9]  = s21[9];
assign s20_g11[8]  = s21[8]  ^ s21[21];
assign s20_g11[7]  = s21[7];
assign s20_g11[6]  = s21[6]  ^ s21[21];
assign s20_g11[5]  = s21[5]  ^ s21[21];
assign s20_g11[4]  = s21[4];
assign s20_g11[3]  = s21[3];
assign s20_g11[2]  = s21[2];
assign s20_g11[1]  = s21[1];
assign s20_g11[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s20_g12[31] = s21[31];
assign s20_g12[30] = s21[30];
assign s20_g12[29] = s21[29];
assign s20_g12[28] = s21[28];
assign s20_g12[27] = s21[27];
assign s20_g12[26] = s21[26];
assign s20_g12[25] = s21[25];
assign s20_g12[24] = s21[24];
assign s20_g12[23] = s21[23];
assign s20_g12[22] = s21[22];
assign s20_g12[21] = 1'b0;
assign s20_g12[20] = s21[20] ^ s21[21];
assign s20_g12[19] = s21[19] ^ s21[21];
assign s20_g12[18] = s21[18];
assign s20_g12[17] = s21[17] ^ s21[21];
assign s20_g12[16] = s21[16];
assign s20_g12[15] = s21[15] ^ s21[21];
assign s20_g12[14] = s21[14];
assign s20_g12[13] = s21[13] ^ s21[21];
assign s20_g12[12] = s21[12];
assign s20_g12[11] = s21[11];
assign s20_g12[10] = s21[10] ^ s21[21];
assign s20_g12[9]  = s21[9];
assign s20_g12[8]  = s21[8]  ^ s21[21];
assign s20_g12[7]  = s21[7]  ^ s21[21];
assign s20_g12[6]  = s21[6]  ^ s21[21];
assign s20_g12[5]  = s21[5]  ^ s21[21];
assign s20_g12[4]  = s21[4];
assign s20_g12[3]  = s21[3];
assign s20_g12[2]  = s21[2];
assign s20_g12[1]  = s21[1];
assign s20_g12[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s20_g13[31] = s21[31];
assign s20_g13[30] = s21[30];
assign s20_g13[29] = s21[29];
assign s20_g13[28] = s21[28];
assign s20_g13[27] = s21[27];
assign s20_g13[26] = s21[26];
assign s20_g13[25] = s21[25];
assign s20_g13[24] = s21[24];
assign s20_g13[23] = s21[23];
assign s20_g13[22] = s21[22];
assign s20_g13[21] = 1'b0;
assign s20_g13[20] = s21[20] ^ s21[21];
assign s20_g13[19] = s21[19];
assign s20_g13[18] = s21[18];
assign s20_g13[17] = s21[17] ^ s21[21];
assign s20_g13[16] = s21[16] ^ s21[21];
assign s20_g13[15] = s21[15] ^ s21[21];
assign s20_g13[14] = s21[14] ^ s21[21];
assign s20_g13[13] = s21[13] ^ s21[21];
assign s20_g13[12] = s21[12] ^ s21[21];
assign s20_g13[11] = s21[11];
assign s20_g13[10] = s21[10] ^ s21[21];
assign s20_g13[9]  = s21[9]  ^ s21[21];
assign s20_g13[8]  = s21[8];
assign s20_g13[7]  = s21[7]  ^ s21[21];
assign s20_g13[6]  = s21[6]  ^ s21[21];
assign s20_g13[5]  = s21[5]  ^ s21[21];
assign s20_g13[4]  = s21[4];
assign s20_g13[3]  = s21[3];
assign s20_g13[2]  = s21[2];
assign s20_g13[1]  = s21[1];
assign s20_g13[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s20_g14[31] = s21[31];
assign s20_g14[30] = s21[30];
assign s20_g14[29] = s21[29];
assign s20_g14[28] = s21[28];
assign s20_g14[27] = s21[27];
assign s20_g14[26] = s21[26];
assign s20_g14[25] = s21[25];
assign s20_g14[24] = s21[24];
assign s20_g14[23] = s21[23];
assign s20_g14[22] = s21[22];
assign s20_g14[21] = 1'b0;
assign s20_g14[20] = s21[20];
assign s20_g14[19] = s21[19] ^ s21[21];
assign s20_g14[18] = s21[18];
assign s20_g14[17] = s21[17];
assign s20_g14[16] = s21[16];
assign s20_g14[15] = s21[15] ^ s21[21];
assign s20_g14[14] = s21[14];
assign s20_g14[13] = s21[13];
assign s20_g14[12] = s21[12] ^ s21[21];
assign s20_g14[11] = s21[11] ^ s21[21];
assign s20_g14[10] = s21[10] ^ s21[21];
assign s20_g14[9]  = s21[9];
assign s20_g14[8]  = s21[8];
assign s20_g14[7]  = s21[7];
assign s20_g14[6]  = s21[6];
assign s20_g14[5]  = s21[5]  ^ s21[21];
assign s20_g14[4]  = s21[4];
assign s20_g14[3]  = s21[3];
assign s20_g14[2]  = s21[2];
assign s20_g14[1]  = s21[1];
assign s20_g14[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s20_g15[31] = s21[31];
assign s20_g15[30] = s21[30];
assign s20_g15[29] = s21[29];
assign s20_g15[28] = s21[28];
assign s20_g15[27] = s21[27];
assign s20_g15[26] = s21[26];
assign s20_g15[25] = s21[25];
assign s20_g15[24] = s21[24];
assign s20_g15[23] = s21[23];
assign s20_g15[22] = s21[22];
assign s20_g15[21] = 1'b0;
assign s20_g15[20] = s21[20] ^ s21[21];
assign s20_g15[19] = s21[19] ^ s21[21];
assign s20_g15[18] = s21[18] ^ s21[21];
assign s20_g15[17] = s21[17] ^ s21[21];
assign s20_g15[16] = s21[16];
assign s20_g15[15] = s21[15];
assign s20_g15[14] = s21[14];
assign s20_g15[13] = s21[13];
assign s20_g15[12] = s21[12];
assign s20_g15[11] = s21[11] ^ s21[21];
assign s20_g15[10] = s21[10] ^ s21[21];
assign s20_g15[9]  = s21[9];
assign s20_g15[8]  = s21[8]  ^ s21[21];
assign s20_g15[7]  = s21[7];
assign s20_g15[6]  = s21[6];
assign s20_g15[5]  = s21[5]  ^ s21[21];
assign s20_g15[4]  = s21[4];
assign s20_g15[3]  = s21[3];
assign s20_g15[2]  = s21[2];
assign s20_g15[1]  = s21[1];
assign s20_g15[0]  = s21[0];

///////////////////////////////////////////////////////////////////////////
// Stage 21 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s20 =
    (poly_sel == 4'd0)  ? s20_g0  :
    (poly_sel == 4'd1)  ? s20_g1  :
    (poly_sel == 4'd2)  ? s20_g2  :
    (poly_sel == 4'd3)  ? s20_g3  :
    (poly_sel == 4'd4)  ? s20_g4  :
    (poly_sel == 4'd5)  ? s20_g5  :
    (poly_sel == 4'd6)  ? s20_g6  :
    (poly_sel == 4'd7)  ? s20_g7  :
    (poly_sel == 4'd8)  ? s20_g8  :
    (poly_sel == 4'd9)  ? s20_g9  :
    (poly_sel == 4'd10) ? s20_g10 :
    (poly_sel == 4'd11) ? s20_g11 :
    (poly_sel == 4'd12) ? s20_g12 :
    (poly_sel == 4'd13) ? s20_g13 :
    (poly_sel == 4'd14) ? s20_g14 :
                          s20_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 20 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s19_g0;
wire [31:0] s19_g1;
wire [31:0] s19_g2;
wire [31:0] s19_g3;
wire [31:0] s19_g4;
wire [31:0] s19_g5;
wire [31:0] s19_g6;
wire [31:0] s19_g7;
wire [31:0] s19_g8;
wire [31:0] s19_g9;
wire [31:0] s19_g10;
wire [31:0] s19_g11;
wire [31:0] s19_g12;
wire [31:0] s19_g13;
wire [31:0] s19_g14;
wire [31:0] s19_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s19_g0[31] = s20[31];
assign s19_g0[30] = s20[30];
assign s19_g0[29] = s20[29];
assign s19_g0[28] = s20[28];
assign s19_g0[27] = s20[27];
assign s19_g0[26] = s20[26];
assign s19_g0[25] = s20[25];
assign s19_g0[24] = s20[24];
assign s19_g0[23] = s20[23];
assign s19_g0[22] = s20[22];
assign s19_g0[21] = s20[21];
assign s19_g0[20] = 1'b0;
assign s19_g0[19] = s20[19];
assign s19_g0[18] = s20[18];
assign s19_g0[17] = s20[17] ^ s20[20];
assign s19_g0[16] = s20[16] ^ s20[20];
assign s19_g0[15] = s20[15];
assign s19_g0[14] = s20[14] ^ s20[20];
assign s19_g0[13] = s20[13];
assign s19_g0[12] = s20[12] ^ s20[20];
assign s19_g0[11] = s20[11] ^ s20[20];
assign s19_g0[10] = s20[10] ^ s20[20];
assign s19_g0[9]  = s20[9];
assign s19_g0[8]  = s20[8];
assign s19_g0[7]  = s20[7]  ^ s20[20];
assign s19_g0[6]  = s20[6];
assign s19_g0[5]  = s20[5];
assign s19_g0[4]  = s20[4]  ^ s20[20];
assign s19_g0[3]  = s20[3];
assign s19_g0[2]  = s20[2];
assign s19_g0[1]  = s20[1];
assign s19_g0[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s19_g1[31] = s20[31];
assign s19_g1[30] = s20[30];
assign s19_g1[29] = s20[29];
assign s19_g1[28] = s20[28];
assign s19_g1[27] = s20[27];
assign s19_g1[26] = s20[26];
assign s19_g1[25] = s20[25];
assign s19_g1[24] = s20[24];
assign s19_g1[23] = s20[23];
assign s19_g1[22] = s20[22];
assign s19_g1[21] = s20[21];
assign s19_g1[20] = 1'b0;
assign s19_g1[19] = s20[19] ^ s20[20];
assign s19_g1[18] = s20[18];
assign s19_g1[17] = s20[17];
assign s19_g1[16] = s20[16] ^ s20[20];
assign s19_g1[15] = s20[15];
assign s19_g1[14] = s20[14] ^ s20[20];
assign s19_g1[13] = s20[13];
assign s19_g1[12] = s20[12] ^ s20[20];
assign s19_g1[11] = s20[11];
assign s19_g1[10] = s20[10];
assign s19_g1[9]  = s20[9]  ^ s20[20];
assign s19_g1[8]  = s20[8];
assign s19_g1[7]  = s20[7]  ^ s20[20];
assign s19_g1[6]  = s20[6];
assign s19_g1[5]  = s20[5]  ^ s20[20];
assign s19_g1[4]  = s20[4]  ^ s20[20];
assign s19_g1[3]  = s20[3];
assign s19_g1[2]  = s20[2];
assign s19_g1[1]  = s20[1];
assign s19_g1[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s19_g2[31] = s20[31];
assign s19_g2[30] = s20[30];
assign s19_g2[29] = s20[29];
assign s19_g2[28] = s20[28];
assign s19_g2[27] = s20[27];
assign s19_g2[26] = s20[26];
assign s19_g2[25] = s20[25];
assign s19_g2[24] = s20[24];
assign s19_g2[23] = s20[23];
assign s19_g2[22] = s20[22];
assign s19_g2[21] = s20[21];
assign s19_g2[20] = 1'b0;
assign s19_g2[19] = s20[19] ^ s20[20];
assign s19_g2[18] = s20[18] ^ s20[20];
assign s19_g2[17] = s20[17];
assign s19_g2[16] = s20[16] ^ s20[20];
assign s19_g2[15] = s20[15];
assign s19_g2[14] = s20[14] ^ s20[20];
assign s19_g2[13] = s20[13];
assign s19_g2[12] = s20[12];
assign s19_g2[11] = s20[11] ^ s20[20];
assign s19_g2[10] = s20[10];
assign s19_g2[9]  = s20[9]  ^ s20[20];
assign s19_g2[8]  = s20[8]  ^ s20[20];
assign s19_g2[7]  = s20[7];
assign s19_g2[6]  = s20[6];
assign s19_g2[5]  = s20[5];
assign s19_g2[4]  = s20[4]  ^ s20[20];
assign s19_g2[3]  = s20[3];
assign s19_g2[2]  = s20[2];
assign s19_g2[1]  = s20[1];
assign s19_g2[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s19_g3[31] = s20[31];
assign s19_g3[30] = s20[30];
assign s19_g3[29] = s20[29];
assign s19_g3[28] = s20[28];
assign s19_g3[27] = s20[27];
assign s19_g3[26] = s20[26];
assign s19_g3[25] = s20[25];
assign s19_g3[24] = s20[24];
assign s19_g3[23] = s20[23];
assign s19_g3[22] = s20[22];
assign s19_g3[21] = s20[21];
assign s19_g3[20] = 1'b0;
assign s19_g3[19] = s20[19];
assign s19_g3[18] = s20[18] ^ s20[20];
assign s19_g3[17] = s20[17];
assign s19_g3[16] = s20[16];
assign s19_g3[15] = s20[15] ^ s20[20];
assign s19_g3[14] = s20[14];
assign s19_g3[13] = s20[13] ^ s20[20];
assign s19_g3[12] = s20[12];
assign s19_g3[11] = s20[11] ^ s20[20];
assign s19_g3[10] = s20[10];
assign s19_g3[9]  = s20[9]  ^ s20[20];
assign s19_g3[8]  = s20[8]  ^ s20[20];
assign s19_g3[7]  = s20[7];
assign s19_g3[6]  = s20[6]  ^ s20[20];
assign s19_g3[5]  = s20[5];
assign s19_g3[4]  = s20[4]  ^ s20[20];
assign s19_g3[3]  = s20[3];
assign s19_g3[2]  = s20[2];
assign s19_g3[1]  = s20[1];
assign s19_g3[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s19_g4[31] = s20[31];
assign s19_g4[30] = s20[30];
assign s19_g4[29] = s20[29];
assign s19_g4[28] = s20[28];
assign s19_g4[27] = s20[27];
assign s19_g4[26] = s20[26];
assign s19_g4[25] = s20[25];
assign s19_g4[24] = s20[24];
assign s19_g4[23] = s20[23];
assign s19_g4[22] = s20[22];
assign s19_g4[21] = s20[21];
assign s19_g4[20] = 1'b0;
assign s19_g4[19] = s20[19] ^ s20[20];
assign s19_g4[18] = s20[18];
assign s19_g4[17] = s20[17] ^ s20[20];
assign s19_g4[16] = s20[16];
assign s19_g4[15] = s20[15];
assign s19_g4[14] = s20[14];
assign s19_g4[13] = s20[13] ^ s20[20];
assign s19_g4[12] = s20[12];
assign s19_g4[11] = s20[11] ^ s20[20];
assign s19_g4[10] = s20[10];
assign s19_g4[9]  = s20[9];
assign s19_g4[8]  = s20[8]  ^ s20[20];
assign s19_g4[7]  = s20[7];
assign s19_g4[6]  = s20[6];
assign s19_g4[5]  = s20[5];
assign s19_g4[4]  = s20[4]  ^ s20[20];
assign s19_g4[3]  = s20[3];
assign s19_g4[2]  = s20[2];
assign s19_g4[1]  = s20[1];
assign s19_g4[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s19_g5[31] = s20[31];
assign s19_g5[30] = s20[30];
assign s19_g5[29] = s20[29];
assign s19_g5[28] = s20[28];
assign s19_g5[27] = s20[27];
assign s19_g5[26] = s20[26];
assign s19_g5[25] = s20[25];
assign s19_g5[24] = s20[24];
assign s19_g5[23] = s20[23];
assign s19_g5[22] = s20[22];
assign s19_g5[21] = s20[21];
assign s19_g5[20] = 1'b0;
assign s19_g5[19] = s20[19];
assign s19_g5[18] = s20[18] ^ s20[20];
assign s19_g5[17] = s20[17] ^ s20[20];
assign s19_g5[16] = s20[16] ^ s20[20];
assign s19_g5[15] = s20[15] ^ s20[20];
assign s19_g5[14] = s20[14] ^ s20[20];
assign s19_g5[13] = s20[13] ^ s20[20];
assign s19_g5[12] = s20[12];
assign s19_g5[11] = s20[11] ^ s20[20];
assign s19_g5[10] = s20[10] ^ s20[20];
assign s19_g5[9]  = s20[9]  ^ s20[20];
assign s19_g5[8]  = s20[8];
assign s19_g5[7]  = s20[7]  ^ s20[20];
assign s19_g5[6]  = s20[6]  ^ s20[20];
assign s19_g5[5]  = s20[5];
assign s19_g5[4]  = s20[4]  ^ s20[20];
assign s19_g5[3]  = s20[3];
assign s19_g5[2]  = s20[2];
assign s19_g5[1]  = s20[1];
assign s19_g5[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s19_g6[31] = s20[31];
assign s19_g6[30] = s20[30];
assign s19_g6[29] = s20[29];
assign s19_g6[28] = s20[28];
assign s19_g6[27] = s20[27];
assign s19_g6[26] = s20[26];
assign s19_g6[25] = s20[25];
assign s19_g6[24] = s20[24];
assign s19_g6[23] = s20[23];
assign s19_g6[22] = s20[22];
assign s19_g6[21] = s20[21];
assign s19_g6[20] = 1'b0;
assign s19_g6[19] = s20[19] ^ s20[20];
assign s19_g6[18] = s20[18];
assign s19_g6[17] = s20[17] ^ s20[20];
assign s19_g6[16] = s20[16];
assign s19_g6[15] = s20[15];
assign s19_g6[14] = s20[14];
assign s19_g6[13] = s20[13] ^ s20[20];
assign s19_g6[12] = s20[12] ^ s20[20];
assign s19_g6[11] = s20[11];
assign s19_g6[10] = s20[10];
assign s19_g6[9]  = s20[9];
assign s19_g6[8]  = s20[8]  ^ s20[20];
assign s19_g6[7]  = s20[7]  ^ s20[20];
assign s19_g6[6]  = s20[6];
assign s19_g6[5]  = s20[5]  ^ s20[20];
assign s19_g6[4]  = s20[4]  ^ s20[20];
assign s19_g6[3]  = s20[3];
assign s19_g6[2]  = s20[2];
assign s19_g6[1]  = s20[1];
assign s19_g6[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s19_g7[31] = s20[31];
assign s19_g7[30] = s20[30];
assign s19_g7[29] = s20[29];
assign s19_g7[28] = s20[28];
assign s19_g7[27] = s20[27];
assign s19_g7[26] = s20[26];
assign s19_g7[25] = s20[25];
assign s19_g7[24] = s20[24];
assign s19_g7[23] = s20[23];
assign s19_g7[22] = s20[22];
assign s19_g7[21] = s20[21];
assign s19_g7[20] = 1'b0;
assign s19_g7[19] = s20[19];
assign s19_g7[18] = s20[18] ^ s20[20];
assign s19_g7[17] = s20[17] ^ s20[20];
assign s19_g7[16] = s20[16] ^ s20[20];
assign s19_g7[15] = s20[15] ^ s20[20];
assign s19_g7[14] = s20[14] ^ s20[20];
assign s19_g7[13] = s20[13];
assign s19_g7[12] = s20[12];
assign s19_g7[11] = s20[11] ^ s20[20];
assign s19_g7[10] = s20[10];
assign s19_g7[9]  = s20[9]  ^ s20[20];
assign s19_g7[8]  = s20[8];
assign s19_g7[7]  = s20[7];
assign s19_g7[6]  = s20[6];
assign s19_g7[5]  = s20[5];
assign s19_g7[4]  = s20[4]  ^ s20[20];
assign s19_g7[3]  = s20[3];
assign s19_g7[2]  = s20[2];
assign s19_g7[1]  = s20[1];
assign s19_g7[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s19_g8[31] = s20[31];
assign s19_g8[30] = s20[30];
assign s19_g8[29] = s20[29];
assign s19_g8[28] = s20[28];
assign s19_g8[27] = s20[27];
assign s19_g8[26] = s20[26];
assign s19_g8[25] = s20[25];
assign s19_g8[24] = s20[24];
assign s19_g8[23] = s20[23];
assign s19_g8[22] = s20[22];
assign s19_g8[21] = s20[21];
assign s19_g8[20] = 1'b0;
assign s19_g8[19] = s20[19] ^ s20[20];
assign s19_g8[18] = s20[18] ^ s20[20];
assign s19_g8[17] = s20[17];
assign s19_g8[16] = s20[16];
assign s19_g8[15] = s20[15];
assign s19_g8[14] = s20[14] ^ s20[20];
assign s19_g8[13] = s20[13];
assign s19_g8[12] = s20[12] ^ s20[20];
assign s19_g8[11] = s20[11];
assign s19_g8[10] = s20[10] ^ s20[20];
assign s19_g8[9]  = s20[9];
assign s19_g8[8]  = s20[8]  ^ s20[20];
assign s19_g8[7]  = s20[7];
assign s19_g8[6]  = s20[6];
assign s19_g8[5]  = s20[5]  ^ s20[20];
assign s19_g8[4]  = s20[4]  ^ s20[20];
assign s19_g8[3]  = s20[3];
assign s19_g8[2]  = s20[2];
assign s19_g8[1]  = s20[1];
assign s19_g8[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s19_g9[31] = s20[31];
assign s19_g9[30] = s20[30];
assign s19_g9[29] = s20[29];
assign s19_g9[28] = s20[28];
assign s19_g9[27] = s20[27];
assign s19_g9[26] = s20[26];
assign s19_g9[25] = s20[25];
assign s19_g9[24] = s20[24];
assign s19_g9[23] = s20[23];
assign s19_g9[22] = s20[22];
assign s19_g9[21] = s20[21];
assign s19_g9[20] = 1'b0;
assign s19_g9[19] = s20[19];
assign s19_g9[18] = s20[18] ^ s20[20];
assign s19_g9[17] = s20[17] ^ s20[20];
assign s19_g9[16] = s20[16] ^ s20[20];
assign s19_g9[15] = s20[15] ^ s20[20];
assign s19_g9[14] = s20[14] ^ s20[20];
assign s19_g9[13] = s20[13];
assign s19_g9[12] = s20[12] ^ s20[20];
assign s19_g9[11] = s20[11] ^ s20[20];
assign s19_g9[10] = s20[10] ^ s20[20];
assign s19_g9[9]  = s20[9];
assign s19_g9[8]  = s20[8];
assign s19_g9[7]  = s20[7];
assign s19_g9[6]  = s20[6]  ^ s20[20];
assign s19_g9[5]  = s20[5];
assign s19_g9[4]  = s20[4]  ^ s20[20];
assign s19_g9[3]  = s20[3];
assign s19_g9[2]  = s20[2];
assign s19_g9[1]  = s20[1];
assign s19_g9[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s19_g10[31] = s20[31];
assign s19_g10[30] = s20[30];
assign s19_g10[29] = s20[29];
assign s19_g10[28] = s20[28];
assign s19_g10[27] = s20[27];
assign s19_g10[26] = s20[26];
assign s19_g10[25] = s20[25];
assign s19_g10[24] = s20[24];
assign s19_g10[23] = s20[23];
assign s19_g10[22] = s20[22];
assign s19_g10[21] = s20[21];
assign s19_g10[20] = 1'b0;
assign s19_g10[19] = s20[19];
assign s19_g10[18] = s20[18];
assign s19_g10[17] = s20[17];
assign s19_g10[16] = s20[16];
assign s19_g10[15] = s20[15] ^ s20[20];
assign s19_g10[14] = s20[14] ^ s20[20];
assign s19_g10[13] = s20[13];
assign s19_g10[12] = s20[12] ^ s20[20];
assign s19_g10[11] = s20[11] ^ s20[20];
assign s19_g10[10] = s20[10];
assign s19_g10[9]  = s20[9];
assign s19_g10[8]  = s20[8];
assign s19_g10[7]  = s20[7];
assign s19_g10[6]  = s20[6];
assign s19_g10[5]  = s20[5]  ^ s20[20];
assign s19_g10[4]  = s20[4]  ^ s20[20];
assign s19_g10[3]  = s20[3];
assign s19_g10[2]  = s20[2];
assign s19_g10[1]  = s20[1];
assign s19_g10[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s19_g11[31] = s20[31];
assign s19_g11[30] = s20[30];
assign s19_g11[29] = s20[29];
assign s19_g11[28] = s20[28];
assign s19_g11[27] = s20[27];
assign s19_g11[26] = s20[26];
assign s19_g11[25] = s20[25];
assign s19_g11[24] = s20[24];
assign s19_g11[23] = s20[23];
assign s19_g11[22] = s20[22];
assign s19_g11[21] = s20[21];
assign s19_g11[20] = 1'b0;
assign s19_g11[19] = s20[19] ^ s20[20];
assign s19_g11[18] = s20[18];
assign s19_g11[17] = s20[17] ^ s20[20];
assign s19_g11[16] = s20[16] ^ s20[20];
assign s19_g11[15] = s20[15];
assign s19_g11[14] = s20[14];
assign s19_g11[13] = s20[13] ^ s20[20];
assign s19_g11[12] = s20[12];
assign s19_g11[11] = s20[11] ^ s20[20];
assign s19_g11[10] = s20[10] ^ s20[20];
assign s19_g11[9]  = s20[9]  ^ s20[20];
assign s19_g11[8]  = s20[8];
assign s19_g11[7]  = s20[7]  ^ s20[20];
assign s19_g11[6]  = s20[6];
assign s19_g11[5]  = s20[5]  ^ s20[20];
assign s19_g11[4]  = s20[4]  ^ s20[20];
assign s19_g11[3]  = s20[3];
assign s19_g11[2]  = s20[2];
assign s19_g11[1]  = s20[1];
assign s19_g11[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s19_g12[31] = s20[31];
assign s19_g12[30] = s20[30];
assign s19_g12[29] = s20[29];
assign s19_g12[28] = s20[28];
assign s19_g12[27] = s20[27];
assign s19_g12[26] = s20[26];
assign s19_g12[25] = s20[25];
assign s19_g12[24] = s20[24];
assign s19_g12[23] = s20[23];
assign s19_g12[22] = s20[22];
assign s19_g12[21] = s20[21];
assign s19_g12[20] = 1'b0;
assign s19_g12[19] = s20[19] ^ s20[20];
assign s19_g12[18] = s20[18] ^ s20[20];
assign s19_g12[17] = s20[17];
assign s19_g12[16] = s20[16] ^ s20[20];
assign s19_g12[15] = s20[15];
assign s19_g12[14] = s20[14] ^ s20[20];
assign s19_g12[13] = s20[13];
assign s19_g12[12] = s20[12] ^ s20[20];
assign s19_g12[11] = s20[11];
assign s19_g12[10] = s20[10];
assign s19_g12[9]  = s20[9]  ^ s20[20];
assign s19_g12[8]  = s20[8];
assign s19_g12[7]  = s20[7]  ^ s20[20];
assign s19_g12[6]  = s20[6]  ^ s20[20];
assign s19_g12[5]  = s20[5]  ^ s20[20];
assign s19_g12[4]  = s20[4]  ^ s20[20];
assign s19_g12[3]  = s20[3];
assign s19_g12[2]  = s20[2];
assign s19_g12[1]  = s20[1];
assign s19_g12[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s19_g13[31] = s20[31];
assign s19_g13[30] = s20[30];
assign s19_g13[29] = s20[29];
assign s19_g13[28] = s20[28];
assign s19_g13[27] = s20[27];
assign s19_g13[26] = s20[26];
assign s19_g13[25] = s20[25];
assign s19_g13[24] = s20[24];
assign s19_g13[23] = s20[23];
assign s19_g13[22] = s20[22];
assign s19_g13[21] = s20[21];
assign s19_g13[20] = 1'b0;
assign s19_g13[19] = s20[19] ^ s20[20];
assign s19_g13[18] = s20[18];
assign s19_g13[17] = s20[17];
assign s19_g13[16] = s20[16] ^ s20[20];
assign s19_g13[15] = s20[15] ^ s20[20];
assign s19_g13[14] = s20[14] ^ s20[20];
assign s19_g13[13] = s20[13] ^ s20[20];
assign s19_g13[12] = s20[12] ^ s20[20];
assign s19_g13[11] = s20[11] ^ s20[20];
assign s19_g13[10] = s20[10];
assign s19_g13[9]  = s20[9]  ^ s20[20];
assign s19_g13[8]  = s20[8]  ^ s20[20];
assign s19_g13[7]  = s20[7];
assign s19_g13[6]  = s20[6]  ^ s20[20];
assign s19_g13[5]  = s20[5]  ^ s20[20];
assign s19_g13[4]  = s20[4]  ^ s20[20];
assign s19_g13[3]  = s20[3];
assign s19_g13[2]  = s20[2];
assign s19_g13[1]  = s20[1];
assign s19_g13[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s19_g14[31] = s20[31];
assign s19_g14[30] = s20[30];
assign s19_g14[29] = s20[29];
assign s19_g14[28] = s20[28];
assign s19_g14[27] = s20[27];
assign s19_g14[26] = s20[26];
assign s19_g14[25] = s20[25];
assign s19_g14[24] = s20[24];
assign s19_g14[23] = s20[23];
assign s19_g14[22] = s20[22];
assign s19_g14[21] = s20[21];
assign s19_g14[20] = 1'b0;
assign s19_g14[19] = s20[19];
assign s19_g14[18] = s20[18] ^ s20[20];
assign s19_g14[17] = s20[17];
assign s19_g14[16] = s20[16];
assign s19_g14[15] = s20[15];
assign s19_g14[14] = s20[14] ^ s20[20];
assign s19_g14[13] = s20[13];
assign s19_g14[12] = s20[12];
assign s19_g14[11] = s20[11] ^ s20[20];
assign s19_g14[10] = s20[10] ^ s20[20];
assign s19_g14[9]  = s20[9]  ^ s20[20];
assign s19_g14[8]  = s20[8];
assign s19_g14[7]  = s20[7];
assign s19_g14[6]  = s20[6];
assign s19_g14[5]  = s20[5];
assign s19_g14[4]  = s20[4]  ^ s20[20];
assign s19_g14[3]  = s20[3];
assign s19_g14[2]  = s20[2];
assign s19_g14[1]  = s20[1];
assign s19_g14[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s19_g15[31] = s20[31];
assign s19_g15[30] = s20[30];
assign s19_g15[29] = s20[29];
assign s19_g15[28] = s20[28];
assign s19_g15[27] = s20[27];
assign s19_g15[26] = s20[26];
assign s19_g15[25] = s20[25];
assign s19_g15[24] = s20[24];
assign s19_g15[23] = s20[23];
assign s19_g15[22] = s20[22];
assign s19_g15[21] = s20[21];
assign s19_g15[20] = 1'b0;
assign s19_g15[19] = s20[19] ^ s20[20];
assign s19_g15[18] = s20[18] ^ s20[20];
assign s19_g15[17] = s20[17] ^ s20[20];
assign s19_g15[16] = s20[16] ^ s20[20];
assign s19_g15[15] = s20[15];
assign s19_g15[14] = s20[14];
assign s19_g15[13] = s20[13];
assign s19_g15[12] = s20[12];
assign s19_g15[11] = s20[11];
assign s19_g15[10] = s20[10] ^ s20[20];
assign s19_g15[9]  = s20[9]  ^ s20[20];
assign s19_g15[8]  = s20[8];
assign s19_g15[7]  = s20[7]  ^ s20[20];
assign s19_g15[6]  = s20[6];
assign s19_g15[5]  = s20[5];
assign s19_g15[4]  = s20[4]  ^ s20[20];
assign s19_g15[3]  = s20[3];
assign s19_g15[2]  = s20[2];
assign s19_g15[1]  = s20[1];
assign s19_g15[0]  = s20[0];

///////////////////////////////////////////////////////////////////////////
// Stage 20 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s19 =
    (poly_sel == 4'd0)  ? s19_g0  :
    (poly_sel == 4'd1)  ? s19_g1  :
    (poly_sel == 4'd2)  ? s19_g2  :
    (poly_sel == 4'd3)  ? s19_g3  :
    (poly_sel == 4'd4)  ? s19_g4  :
    (poly_sel == 4'd5)  ? s19_g5  :
    (poly_sel == 4'd6)  ? s19_g6  :
    (poly_sel == 4'd7)  ? s19_g7  :
    (poly_sel == 4'd8)  ? s19_g8  :
    (poly_sel == 4'd9)  ? s19_g9  :
    (poly_sel == 4'd10) ? s19_g10 :
    (poly_sel == 4'd11) ? s19_g11 :
    (poly_sel == 4'd12) ? s19_g12 :
    (poly_sel == 4'd13) ? s19_g13 :
    (poly_sel == 4'd14) ? s19_g14 :
                          s19_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 19 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s18_g0;
wire [31:0] s18_g1;
wire [31:0] s18_g2;
wire [31:0] s18_g3;
wire [31:0] s18_g4;
wire [31:0] s18_g5;
wire [31:0] s18_g6;
wire [31:0] s18_g7;
wire [31:0] s18_g8;
wire [31:0] s18_g9;
wire [31:0] s18_g10;
wire [31:0] s18_g11;
wire [31:0] s18_g12;
wire [31:0] s18_g13;
wire [31:0] s18_g14;
wire [31:0] s18_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s18_g0[31] = s19[31];
assign s18_g0[30] = s19[30];
assign s18_g0[29] = s19[29];
assign s18_g0[28] = s19[28];
assign s18_g0[27] = s19[27];
assign s18_g0[26] = s19[26];
assign s18_g0[25] = s19[25];
assign s18_g0[24] = s19[24];
assign s18_g0[23] = s19[23];
assign s18_g0[22] = s19[22];
assign s18_g0[21] = s19[21];
assign s18_g0[20] = s19[20];
assign s18_g0[19] = 1'b0;
assign s18_g0[18] = s19[18];
assign s18_g0[17] = s19[17];
assign s18_g0[16] = s19[16] ^ s19[19];
assign s18_g0[15] = s19[15] ^ s19[19];
assign s18_g0[14] = s19[14];
assign s18_g0[13] = s19[13] ^ s19[19];
assign s18_g0[12] = s19[12];
assign s18_g0[11] = s19[11] ^ s19[19];
assign s18_g0[10] = s19[10] ^ s19[19];
assign s18_g0[9]  = s19[9]  ^ s19[19];
assign s18_g0[8]  = s19[8];
assign s18_g0[7]  = s19[7];
assign s18_g0[6]  = s19[6]  ^ s19[19];
assign s18_g0[5]  = s19[5];
assign s18_g0[4]  = s19[4];
assign s18_g0[3]  = s19[3]  ^ s19[19];
assign s18_g0[2]  = s19[2];
assign s18_g0[1]  = s19[1];
assign s18_g0[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s18_g1[31] = s19[31];
assign s18_g1[30] = s19[30];
assign s18_g1[29] = s19[29];
assign s18_g1[28] = s19[28];
assign s18_g1[27] = s19[27];
assign s18_g1[26] = s19[26];
assign s18_g1[25] = s19[25];
assign s18_g1[24] = s19[24];
assign s18_g1[23] = s19[23];
assign s18_g1[22] = s19[22];
assign s18_g1[21] = s19[21];
assign s18_g1[20] = s19[20];
assign s18_g1[19] = 1'b0;
assign s18_g1[18] = s19[18] ^ s19[19];
assign s18_g1[17] = s19[17];
assign s18_g1[16] = s19[16];
assign s18_g1[15] = s19[15] ^ s19[19];
assign s18_g1[14] = s19[14];
assign s18_g1[13] = s19[13] ^ s19[19];
assign s18_g1[12] = s19[12];
assign s18_g1[11] = s19[11] ^ s19[19];
assign s18_g1[10] = s19[10];
assign s18_g1[9]  = s19[9];
assign s18_g1[8]  = s19[8]  ^ s19[19];
assign s18_g1[7]  = s19[7];
assign s18_g1[6]  = s19[6]  ^ s19[19];
assign s18_g1[5]  = s19[5];
assign s18_g1[4]  = s19[4]  ^ s19[19];
assign s18_g1[3]  = s19[3]  ^ s19[19];
assign s18_g1[2]  = s19[2];
assign s18_g1[1]  = s19[1];
assign s18_g1[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s18_g2[31] = s19[31];
assign s18_g2[30] = s19[30];
assign s18_g2[29] = s19[29];
assign s18_g2[28] = s19[28];
assign s18_g2[27] = s19[27];
assign s18_g2[26] = s19[26];
assign s18_g2[25] = s19[25];
assign s18_g2[24] = s19[24];
assign s18_g2[23] = s19[23];
assign s18_g2[22] = s19[22];
assign s18_g2[21] = s19[21];
assign s18_g2[20] = s19[20];
assign s18_g2[19] = 1'b0;
assign s18_g2[18] = s19[18] ^ s19[19];
assign s18_g2[17] = s19[17] ^ s19[19];
assign s18_g2[16] = s19[16];
assign s18_g2[15] = s19[15] ^ s19[19];
assign s18_g2[14] = s19[14];
assign s18_g2[13] = s19[13] ^ s19[19];
assign s18_g2[12] = s19[12];
assign s18_g2[11] = s19[11];
assign s18_g2[10] = s19[10] ^ s19[19];
assign s18_g2[9]  = s19[9];
assign s18_g2[8]  = s19[8]  ^ s19[19];
assign s18_g2[7]  = s19[7]  ^ s19[19];
assign s18_g2[6]  = s19[6];
assign s18_g2[5]  = s19[5];
assign s18_g2[4]  = s19[4];
assign s18_g2[3]  = s19[3]  ^ s19[19];
assign s18_g2[2]  = s19[2];
assign s18_g2[1]  = s19[1];
assign s18_g2[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s18_g3[31] = s19[31];
assign s18_g3[30] = s19[30];
assign s18_g3[29] = s19[29];
assign s18_g3[28] = s19[28];
assign s18_g3[27] = s19[27];
assign s18_g3[26] = s19[26];
assign s18_g3[25] = s19[25];
assign s18_g3[24] = s19[24];
assign s18_g3[23] = s19[23];
assign s18_g3[22] = s19[22];
assign s18_g3[21] = s19[21];
assign s18_g3[20] = s19[20];
assign s18_g3[19] = 1'b0;
assign s18_g3[18] = s19[18];
assign s18_g3[17] = s19[17] ^ s19[19];
assign s18_g3[16] = s19[16];
assign s18_g3[15] = s19[15];
assign s18_g3[14] = s19[14] ^ s19[19];
assign s18_g3[13] = s19[13];
assign s18_g3[12] = s19[12] ^ s19[19];
assign s18_g3[11] = s19[11];
assign s18_g3[10] = s19[10] ^ s19[19];
assign s18_g3[9]  = s19[9];
assign s18_g3[8]  = s19[8]  ^ s19[19];
assign s18_g3[7]  = s19[7]  ^ s19[19];
assign s18_g3[6]  = s19[6];
assign s18_g3[5]  = s19[5]  ^ s19[19];
assign s18_g3[4]  = s19[4];
assign s18_g3[3]  = s19[3]  ^ s19[19];
assign s18_g3[2]  = s19[2];
assign s18_g3[1]  = s19[1];
assign s18_g3[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s18_g4[31] = s19[31];
assign s18_g4[30] = s19[30];
assign s18_g4[29] = s19[29];
assign s18_g4[28] = s19[28];
assign s18_g4[27] = s19[27];
assign s18_g4[26] = s19[26];
assign s18_g4[25] = s19[25];
assign s18_g4[24] = s19[24];
assign s18_g4[23] = s19[23];
assign s18_g4[22] = s19[22];
assign s18_g4[21] = s19[21];
assign s18_g4[20] = s19[20];
assign s18_g4[19] = 1'b0;
assign s18_g4[18] = s19[18] ^ s19[19];
assign s18_g4[17] = s19[17];
assign s18_g4[16] = s19[16] ^ s19[19];
assign s18_g4[15] = s19[15];
assign s18_g4[14] = s19[14];
assign s18_g4[13] = s19[13];
assign s18_g4[12] = s19[12] ^ s19[19];
assign s18_g4[11] = s19[11];
assign s18_g4[10] = s19[10] ^ s19[19];
assign s18_g4[9]  = s19[9];
assign s18_g4[8]  = s19[8];
assign s18_g4[7]  = s19[7]  ^ s19[19];
assign s18_g4[6]  = s19[6];
assign s18_g4[5]  = s19[5];
assign s18_g4[4]  = s19[4];
assign s18_g4[3]  = s19[3]  ^ s19[19];
assign s18_g4[2]  = s19[2];
assign s18_g4[1]  = s19[1];
assign s18_g4[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s18_g5[31] = s19[31];
assign s18_g5[30] = s19[30];
assign s18_g5[29] = s19[29];
assign s18_g5[28] = s19[28];
assign s18_g5[27] = s19[27];
assign s18_g5[26] = s19[26];
assign s18_g5[25] = s19[25];
assign s18_g5[24] = s19[24];
assign s18_g5[23] = s19[23];
assign s18_g5[22] = s19[22];
assign s18_g5[21] = s19[21];
assign s18_g5[20] = s19[20];
assign s18_g5[19] = 1'b0;
assign s18_g5[18] = s19[18];
assign s18_g5[17] = s19[17] ^ s19[19];
assign s18_g5[16] = s19[16] ^ s19[19];
assign s18_g5[15] = s19[15] ^ s19[19];
assign s18_g5[14] = s19[14] ^ s19[19];
assign s18_g5[13] = s19[13] ^ s19[19];
assign s18_g5[12] = s19[12] ^ s19[19];
assign s18_g5[11] = s19[11];
assign s18_g5[10] = s19[10] ^ s19[19];
assign s18_g5[9]  = s19[9]  ^ s19[19];
assign s18_g5[8]  = s19[8]  ^ s19[19];
assign s18_g5[7]  = s19[7];
assign s18_g5[6]  = s19[6]  ^ s19[19];
assign s18_g5[5]  = s19[5]  ^ s19[19];
assign s18_g5[4]  = s19[4];
assign s18_g5[3]  = s19[3]  ^ s19[19];
assign s18_g5[2]  = s19[2];
assign s18_g5[1]  = s19[1];
assign s18_g5[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s18_g6[31] = s19[31];
assign s18_g6[30] = s19[30];
assign s18_g6[29] = s19[29];
assign s18_g6[28] = s19[28];
assign s18_g6[27] = s19[27];
assign s18_g6[26] = s19[26];
assign s18_g6[25] = s19[25];
assign s18_g6[24] = s19[24];
assign s18_g6[23] = s19[23];
assign s18_g6[22] = s19[22];
assign s18_g6[21] = s19[21];
assign s18_g6[20] = s19[20];
assign s18_g6[19] = 1'b0;
assign s18_g6[18] = s19[18] ^ s19[19];
assign s18_g6[17] = s19[17];
assign s18_g6[16] = s19[16] ^ s19[19];
assign s18_g6[15] = s19[15];
assign s18_g6[14] = s19[14];
assign s18_g6[13] = s19[13];
assign s18_g6[12] = s19[12] ^ s19[19];
assign s18_g6[11] = s19[11] ^ s19[19];
assign s18_g6[10] = s19[10];
assign s18_g6[9]  = s19[9];
assign s18_g6[8]  = s19[8];
assign s18_g6[7]  = s19[7]  ^ s19[19];
assign s18_g6[6]  = s19[6]  ^ s19[19];
assign s18_g6[5]  = s19[5];
assign s18_g6[4]  = s19[4]  ^ s19[19];
assign s18_g6[3]  = s19[3]  ^ s19[19];
assign s18_g6[2]  = s19[2];
assign s18_g6[1]  = s19[1];
assign s18_g6[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s18_g7[31] = s19[31];
assign s18_g7[30] = s19[30];
assign s18_g7[29] = s19[29];
assign s18_g7[28] = s19[28];
assign s18_g7[27] = s19[27];
assign s18_g7[26] = s19[26];
assign s18_g7[25] = s19[25];
assign s18_g7[24] = s19[24];
assign s18_g7[23] = s19[23];
assign s18_g7[22] = s19[22];
assign s18_g7[21] = s19[21];
assign s18_g7[20] = s19[20];
assign s18_g7[19] = 1'b0;
assign s18_g7[18] = s19[18];
assign s18_g7[17] = s19[17] ^ s19[19];
assign s18_g7[16] = s19[16] ^ s19[19];
assign s18_g7[15] = s19[15] ^ s19[19];
assign s18_g7[14] = s19[14] ^ s19[19];
assign s18_g7[13] = s19[13] ^ s19[19];
assign s18_g7[12] = s19[12];
assign s18_g7[11] = s19[11];
assign s18_g7[10] = s19[10] ^ s19[19];
assign s18_g7[9]  = s19[9];
assign s18_g7[8]  = s19[8]  ^ s19[19];
assign s18_g7[7]  = s19[7];
assign s18_g7[6]  = s19[6];
assign s18_g7[5]  = s19[5];
assign s18_g7[4]  = s19[4];
assign s18_g7[3]  = s19[3]  ^ s19[19];
assign s18_g7[2]  = s19[2];
assign s18_g7[1]  = s19[1];
assign s18_g7[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s18_g8[31] = s19[31];
assign s18_g8[30] = s19[30];
assign s18_g8[29] = s19[29];
assign s18_g8[28] = s19[28];
assign s18_g8[27] = s19[27];
assign s18_g8[26] = s19[26];
assign s18_g8[25] = s19[25];
assign s18_g8[24] = s19[24];
assign s18_g8[23] = s19[23];
assign s18_g8[22] = s19[22];
assign s18_g8[21] = s19[21];
assign s18_g8[20] = s19[20];
assign s18_g8[19] = 1'b0;
assign s18_g8[18] = s19[18] ^ s19[19];
assign s18_g8[17] = s19[17] ^ s19[19];
assign s18_g8[16] = s19[16];
assign s18_g8[15] = s19[15];
assign s18_g8[14] = s19[14];
assign s18_g8[13] = s19[13] ^ s19[19];
assign s18_g8[12] = s19[12];
assign s18_g8[11] = s19[11] ^ s19[19];
assign s18_g8[10] = s19[10];
assign s18_g8[9]  = s19[9]  ^ s19[19];
assign s18_g8[8]  = s19[8];
assign s18_g8[7]  = s19[7]  ^ s19[19];
assign s18_g8[6]  = s19[6];
assign s18_g8[5]  = s19[5];
assign s18_g8[4]  = s19[4]  ^ s19[19];
assign s18_g8[3]  = s19[3]  ^ s19[19];
assign s18_g8[2]  = s19[2];
assign s18_g8[1]  = s19[1];
assign s18_g8[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s18_g9[31] = s19[31];
assign s18_g9[30] = s19[30];
assign s18_g9[29] = s19[29];
assign s18_g9[28] = s19[28];
assign s18_g9[27] = s19[27];
assign s18_g9[26] = s19[26];
assign s18_g9[25] = s19[25];
assign s18_g9[24] = s19[24];
assign s18_g9[23] = s19[23];
assign s18_g9[22] = s19[22];
assign s18_g9[21] = s19[21];
assign s18_g9[20] = s19[20];
assign s18_g9[19] = 1'b0;
assign s18_g9[18] = s19[18];
assign s18_g9[17] = s19[17] ^ s19[19];
assign s18_g9[16] = s19[16] ^ s19[19];
assign s18_g9[15] = s19[15] ^ s19[19];
assign s18_g9[14] = s19[14] ^ s19[19];
assign s18_g9[13] = s19[13] ^ s19[19];
assign s18_g9[12] = s19[12];
assign s18_g9[11] = s19[11] ^ s19[19];
assign s18_g9[10] = s19[10] ^ s19[19];
assign s18_g9[9]  = s19[9]  ^ s19[19];
assign s18_g9[8]  = s19[8];
assign s18_g9[7]  = s19[7];
assign s18_g9[6]  = s19[6];
assign s18_g9[5]  = s19[5]  ^ s19[19];
assign s18_g9[4]  = s19[4];
assign s18_g9[3]  = s19[3]  ^ s19[19];
assign s18_g9[2]  = s19[2];
assign s18_g9[1]  = s19[1];
assign s18_g9[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s18_g10[31] = s19[31];
assign s18_g10[30] = s19[30];
assign s18_g10[29] = s19[29];
assign s18_g10[28] = s19[28];
assign s18_g10[27] = s19[27];
assign s18_g10[26] = s19[26];
assign s18_g10[25] = s19[25];
assign s18_g10[24] = s19[24];
assign s18_g10[23] = s19[23];
assign s18_g10[22] = s19[22];
assign s18_g10[21] = s19[21];
assign s18_g10[20] = s19[20];
assign s18_g10[19] = 1'b0;
assign s18_g10[18] = s19[18];
assign s18_g10[17] = s19[17];
assign s18_g10[16] = s19[16];
assign s18_g10[15] = s19[15];
assign s18_g10[14] = s19[14] ^ s19[19];
assign s18_g10[13] = s19[13] ^ s19[19];
assign s18_g10[12] = s19[12];
assign s18_g10[11] = s19[11] ^ s19[19];
assign s18_g10[10] = s19[10] ^ s19[19];
assign s18_g10[9]  = s19[9];
assign s18_g10[8]  = s19[8];
assign s18_g10[7]  = s19[7];
assign s18_g10[6]  = s19[6];
assign s18_g10[5]  = s19[5];
assign s18_g10[4]  = s19[4]  ^ s19[19];
assign s18_g10[3]  = s19[3]  ^ s19[19];
assign s18_g10[2]  = s19[2];
assign s18_g10[1]  = s19[1];
assign s18_g10[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s18_g11[31] = s19[31];
assign s18_g11[30] = s19[30];
assign s18_g11[29] = s19[29];
assign s18_g11[28] = s19[28];
assign s18_g11[27] = s19[27];
assign s18_g11[26] = s19[26];
assign s18_g11[25] = s19[25];
assign s18_g11[24] = s19[24];
assign s18_g11[23] = s19[23];
assign s18_g11[22] = s19[22];
assign s18_g11[21] = s19[21];
assign s18_g11[20] = s19[20];
assign s18_g11[19] = 1'b0;
assign s18_g11[18] = s19[18] ^ s19[19];
assign s18_g11[17] = s19[17];
assign s18_g11[16] = s19[16] ^ s19[19];
assign s18_g11[15] = s19[15] ^ s19[19];
assign s18_g11[14] = s19[14];
assign s18_g11[13] = s19[13];
assign s18_g11[12] = s19[12] ^ s19[19];
assign s18_g11[11] = s19[11];
assign s18_g11[10] = s19[10] ^ s19[19];
assign s18_g11[9]  = s19[9]  ^ s19[19];
assign s18_g11[8]  = s19[8]  ^ s19[19];
assign s18_g11[7]  = s19[7];
assign s18_g11[6]  = s19[6]  ^ s19[19];
assign s18_g11[5]  = s19[5];
assign s18_g11[4]  = s19[4]  ^ s19[19];
assign s18_g11[3]  = s19[3]  ^ s19[19];
assign s18_g11[2]  = s19[2];
assign s18_g11[1]  = s19[1];
assign s18_g11[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s18_g12[31] = s19[31];
assign s18_g12[30] = s19[30];
assign s18_g12[29] = s19[29];
assign s18_g12[28] = s19[28];
assign s18_g12[27] = s19[27];
assign s18_g12[26] = s19[26];
assign s18_g12[25] = s19[25];
assign s18_g12[24] = s19[24];
assign s18_g12[23] = s19[23];
assign s18_g12[22] = s19[22];
assign s18_g12[21] = s19[21];
assign s18_g12[20] = s19[20];
assign s18_g12[19] = 1'b0;
assign s18_g12[18] = s19[18] ^ s19[19];
assign s18_g12[17] = s19[17] ^ s19[19];
assign s18_g12[16] = s19[16];
assign s18_g12[15] = s19[15] ^ s19[19];
assign s18_g12[14] = s19[14];
assign s18_g12[13] = s19[13] ^ s19[19];
assign s18_g12[12] = s19[12];
assign s18_g12[11] = s19[11] ^ s19[19];
assign s18_g12[10] = s19[10];
assign s18_g12[9]  = s19[9];
assign s18_g12[8]  = s19[8]  ^ s19[19];
assign s18_g12[7]  = s19[7];
assign s18_g12[6]  = s19[6]  ^ s19[19];
assign s18_g12[5]  = s19[5]  ^ s19[19];
assign s18_g12[4]  = s19[4]  ^ s19[19];
assign s18_g12[3]  = s19[3]  ^ s19[19];
assign s18_g12[2]  = s19[2];
assign s18_g12[1]  = s19[1];
assign s18_g12[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s18_g13[31] = s19[31];
assign s18_g13[30] = s19[30];
assign s18_g13[29] = s19[29];
assign s18_g13[28] = s19[28];
assign s18_g13[27] = s19[27];
assign s18_g13[26] = s19[26];
assign s18_g13[25] = s19[25];
assign s18_g13[24] = s19[24];
assign s18_g13[23] = s19[23];
assign s18_g13[22] = s19[22];
assign s18_g13[21] = s19[21];
assign s18_g13[20] = s19[20];
assign s18_g13[19] = 1'b0;
assign s18_g13[18] = s19[18] ^ s19[19];
assign s18_g13[17] = s19[17];
assign s18_g13[16] = s19[16];
assign s18_g13[15] = s19[15] ^ s19[19];
assign s18_g13[14] = s19[14] ^ s19[19];
assign s18_g13[13] = s19[13] ^ s19[19];
assign s18_g13[12] = s19[12] ^ s19[19];
assign s18_g13[11] = s19[11] ^ s19[19];
assign s18_g13[10] = s19[10] ^ s19[19];
assign s18_g13[9]  = s19[9];
assign s18_g13[8]  = s19[8]  ^ s19[19];
assign s18_g13[7]  = s19[7]  ^ s19[19];
assign s18_g13[6]  = s19[6];
assign s18_g13[5]  = s19[5]  ^ s19[19];
assign s18_g13[4]  = s19[4]  ^ s19[19];
assign s18_g13[3]  = s19[3]  ^ s19[19];
assign s18_g13[2]  = s19[2];
assign s18_g13[1]  = s19[1];
assign s18_g13[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s18_g14[31] = s19[31];
assign s18_g14[30] = s19[30];
assign s18_g14[29] = s19[29];
assign s18_g14[28] = s19[28];
assign s18_g14[27] = s19[27];
assign s18_g14[26] = s19[26];
assign s18_g14[25] = s19[25];
assign s18_g14[24] = s19[24];
assign s18_g14[23] = s19[23];
assign s18_g14[22] = s19[22];
assign s18_g14[21] = s19[21];
assign s18_g14[20] = s19[20];
assign s18_g14[19] = 1'b0;
assign s18_g14[18] = s19[18];
assign s18_g14[17] = s19[17] ^ s19[19];
assign s18_g14[16] = s19[16];
assign s18_g14[15] = s19[15];
assign s18_g14[14] = s19[14];
assign s18_g14[13] = s19[13] ^ s19[19];
assign s18_g14[12] = s19[12];
assign s18_g14[11] = s19[11];
assign s18_g14[10] = s19[10] ^ s19[19];
assign s18_g14[9]  = s19[9]  ^ s19[19];
assign s18_g14[8]  = s19[8]  ^ s19[19];
assign s18_g14[7]  = s19[7];
assign s18_g14[6]  = s19[6];
assign s18_g14[5]  = s19[5];
assign s18_g14[4]  = s19[4];
assign s18_g14[3]  = s19[3]  ^ s19[19];
assign s18_g14[2]  = s19[2];
assign s18_g14[1]  = s19[1];
assign s18_g14[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s18_g15[31] = s19[31];
assign s18_g15[30] = s19[30];
assign s18_g15[29] = s19[29];
assign s18_g15[28] = s19[28];
assign s18_g15[27] = s19[27];
assign s18_g15[26] = s19[26];
assign s18_g15[25] = s19[25];
assign s18_g15[24] = s19[24];
assign s18_g15[23] = s19[23];
assign s18_g15[22] = s19[22];
assign s18_g15[21] = s19[21];
assign s18_g15[20] = s19[20];
assign s18_g15[19] = 1'b0;
assign s18_g15[18] = s19[18] ^ s19[19];
assign s18_g15[17] = s19[17] ^ s19[19];
assign s18_g15[16] = s19[16] ^ s19[19];
assign s18_g15[15] = s19[15] ^ s19[19];
assign s18_g15[14] = s19[14];
assign s18_g15[13] = s19[13];
assign s18_g15[12] = s19[12];
assign s18_g15[11] = s19[11];
assign s18_g15[10] = s19[10];
assign s18_g15[9]  = s19[9]  ^ s19[19];
assign s18_g15[8]  = s19[8]  ^ s19[19];
assign s18_g15[7]  = s19[7];
assign s18_g15[6]  = s19[6]  ^ s19[19];
assign s18_g15[5]  = s19[5];
assign s18_g15[4]  = s19[4];
assign s18_g15[3]  = s19[3]  ^ s19[19];
assign s18_g15[2]  = s19[2];
assign s18_g15[1]  = s19[1];
assign s18_g15[0]  = s19[0];

///////////////////////////////////////////////////////////////////////////
// Stage 19 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s18 =
    (poly_sel == 4'd0)  ? s18_g0  :
    (poly_sel == 4'd1)  ? s18_g1  :
    (poly_sel == 4'd2)  ? s18_g2  :
    (poly_sel == 4'd3)  ? s18_g3  :
    (poly_sel == 4'd4)  ? s18_g4  :
    (poly_sel == 4'd5)  ? s18_g5  :
    (poly_sel == 4'd6)  ? s18_g6  :
    (poly_sel == 4'd7)  ? s18_g7  :
    (poly_sel == 4'd8)  ? s18_g8  :
    (poly_sel == 4'd9)  ? s18_g9  :
    (poly_sel == 4'd10) ? s18_g10 :
    (poly_sel == 4'd11) ? s18_g11 :
    (poly_sel == 4'd12) ? s18_g12 :
    (poly_sel == 4'd13) ? s18_g13 :
    (poly_sel == 4'd14) ? s18_g14 :
                          s18_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 18 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s17_g0;
wire [31:0] s17_g1;
wire [31:0] s17_g2;
wire [31:0] s17_g3;
wire [31:0] s17_g4;
wire [31:0] s17_g5;
wire [31:0] s17_g6;
wire [31:0] s17_g7;
wire [31:0] s17_g8;
wire [31:0] s17_g9;
wire [31:0] s17_g10;
wire [31:0] s17_g11;
wire [31:0] s17_g12;
wire [31:0] s17_g13;
wire [31:0] s17_g14;
wire [31:0] s17_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s17_g0[31] = s18[31];
assign s17_g0[30] = s18[30];
assign s17_g0[29] = s18[29];
assign s17_g0[28] = s18[28];
assign s17_g0[27] = s18[27];
assign s17_g0[26] = s18[26];
assign s17_g0[25] = s18[25];
assign s17_g0[24] = s18[24];
assign s17_g0[23] = s18[23];
assign s17_g0[22] = s18[22];
assign s17_g0[21] = s18[21];
assign s17_g0[20] = s18[20];
assign s17_g0[19] = s18[19];
assign s17_g0[18] = 1'b0;
assign s17_g0[17] = s18[17];
assign s17_g0[16] = s18[16];
assign s17_g0[15] = s18[15] ^ s18[18];
assign s17_g0[14] = s18[14] ^ s18[18];
assign s17_g0[13] = s18[13];
assign s17_g0[12] = s18[12] ^ s18[18];
assign s17_g0[11] = s18[11];
assign s17_g0[10] = s18[10] ^ s18[18];
assign s17_g0[9]  = s18[9]  ^ s18[18];
assign s17_g0[8]  = s18[8]  ^ s18[18];
assign s17_g0[7]  = s18[7];
assign s17_g0[6]  = s18[6];
assign s17_g0[5]  = s18[5]  ^ s18[18];
assign s17_g0[4]  = s18[4];
assign s17_g0[3]  = s18[3];
assign s17_g0[2]  = s18[2]  ^ s18[18];
assign s17_g0[1]  = s18[1];
assign s17_g0[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s17_g1[31] = s18[31];
assign s17_g1[30] = s18[30];
assign s17_g1[29] = s18[29];
assign s17_g1[28] = s18[28];
assign s17_g1[27] = s18[27];
assign s17_g1[26] = s18[26];
assign s17_g1[25] = s18[25];
assign s17_g1[24] = s18[24];
assign s17_g1[23] = s18[23];
assign s17_g1[22] = s18[22];
assign s17_g1[21] = s18[21];
assign s17_g1[20] = s18[20];
assign s17_g1[19] = s18[19];
assign s17_g1[18] = 1'b0;
assign s17_g1[17] = s18[17] ^ s18[18];
assign s17_g1[16] = s18[16];
assign s17_g1[15] = s18[15];
assign s17_g1[14] = s18[14] ^ s18[18];
assign s17_g1[13] = s18[13];
assign s17_g1[12] = s18[12] ^ s18[18];
assign s17_g1[11] = s18[11];
assign s17_g1[10] = s18[10] ^ s18[18];
assign s17_g1[9]  = s18[9];
assign s17_g1[8]  = s18[8];
assign s17_g1[7]  = s18[7]  ^ s18[18];
assign s17_g1[6]  = s18[6];
assign s17_g1[5]  = s18[5]  ^ s18[18];
assign s17_g1[4]  = s18[4];
assign s17_g1[3]  = s18[3]  ^ s18[18];
assign s17_g1[2]  = s18[2]  ^ s18[18];
assign s17_g1[1]  = s18[1];
assign s17_g1[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s17_g2[31] = s18[31];
assign s17_g2[30] = s18[30];
assign s17_g2[29] = s18[29];
assign s17_g2[28] = s18[28];
assign s17_g2[27] = s18[27];
assign s17_g2[26] = s18[26];
assign s17_g2[25] = s18[25];
assign s17_g2[24] = s18[24];
assign s17_g2[23] = s18[23];
assign s17_g2[22] = s18[22];
assign s17_g2[21] = s18[21];
assign s17_g2[20] = s18[20];
assign s17_g2[19] = s18[19];
assign s17_g2[18] = 1'b0;
assign s17_g2[17] = s18[17] ^ s18[18];
assign s17_g2[16] = s18[16] ^ s18[18];
assign s17_g2[15] = s18[15];
assign s17_g2[14] = s18[14] ^ s18[18];
assign s17_g2[13] = s18[13];
assign s17_g2[12] = s18[12] ^ s18[18];
assign s17_g2[11] = s18[11];
assign s17_g2[10] = s18[10];
assign s17_g2[9]  = s18[9]  ^ s18[18];
assign s17_g2[8]  = s18[8];
assign s17_g2[7]  = s18[7]  ^ s18[18];
assign s17_g2[6]  = s18[6]  ^ s18[18];
assign s17_g2[5]  = s18[5];
assign s17_g2[4]  = s18[4];
assign s17_g2[3]  = s18[3];
assign s17_g2[2]  = s18[2]  ^ s18[18];
assign s17_g2[1]  = s18[1];
assign s17_g2[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s17_g3[31] = s18[31];
assign s17_g3[30] = s18[30];
assign s17_g3[29] = s18[29];
assign s17_g3[28] = s18[28];
assign s17_g3[27] = s18[27];
assign s17_g3[26] = s18[26];
assign s17_g3[25] = s18[25];
assign s17_g3[24] = s18[24];
assign s17_g3[23] = s18[23];
assign s17_g3[22] = s18[22];
assign s17_g3[21] = s18[21];
assign s17_g3[20] = s18[20];
assign s17_g3[19] = s18[19];
assign s17_g3[18] = 1'b0;
assign s17_g3[17] = s18[17];
assign s17_g3[16] = s18[16] ^ s18[18];
assign s17_g3[15] = s18[15];
assign s17_g3[14] = s18[14];
assign s17_g3[13] = s18[13] ^ s18[18];
assign s17_g3[12] = s18[12];
assign s17_g3[11] = s18[11] ^ s18[18];
assign s17_g3[10] = s18[10];
assign s17_g3[9]  = s18[9]  ^ s18[18];
assign s17_g3[8]  = s18[8];
assign s17_g3[7]  = s18[7]  ^ s18[18];
assign s17_g3[6]  = s18[6]  ^ s18[18];
assign s17_g3[5]  = s18[5];
assign s17_g3[4]  = s18[4]  ^ s18[18];
assign s17_g3[3]  = s18[3];
assign s17_g3[2]  = s18[2]  ^ s18[18];
assign s17_g3[1]  = s18[1];
assign s17_g3[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s17_g4[31] = s18[31];
assign s17_g4[30] = s18[30];
assign s17_g4[29] = s18[29];
assign s17_g4[28] = s18[28];
assign s17_g4[27] = s18[27];
assign s17_g4[26] = s18[26];
assign s17_g4[25] = s18[25];
assign s17_g4[24] = s18[24];
assign s17_g4[23] = s18[23];
assign s17_g4[22] = s18[22];
assign s17_g4[21] = s18[21];
assign s17_g4[20] = s18[20];
assign s17_g4[19] = s18[19];
assign s17_g4[18] = 1'b0;
assign s17_g4[17] = s18[17] ^ s18[18];
assign s17_g4[16] = s18[16];
assign s17_g4[15] = s18[15] ^ s18[18];
assign s17_g4[14] = s18[14];
assign s17_g4[13] = s18[13];
assign s17_g4[12] = s18[12];
assign s17_g4[11] = s18[11] ^ s18[18];
assign s17_g4[10] = s18[10];
assign s17_g4[9]  = s18[9]  ^ s18[18];
assign s17_g4[8]  = s18[8];
assign s17_g4[7]  = s18[7];
assign s17_g4[6]  = s18[6]  ^ s18[18];
assign s17_g4[5]  = s18[5];
assign s17_g4[4]  = s18[4];
assign s17_g4[3]  = s18[3];
assign s17_g4[2]  = s18[2]  ^ s18[18];
assign s17_g4[1]  = s18[1];
assign s17_g4[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s17_g5[31] = s18[31];
assign s17_g5[30] = s18[30];
assign s17_g5[29] = s18[29];
assign s17_g5[28] = s18[28];
assign s17_g5[27] = s18[27];
assign s17_g5[26] = s18[26];
assign s17_g5[25] = s18[25];
assign s17_g5[24] = s18[24];
assign s17_g5[23] = s18[23];
assign s17_g5[22] = s18[22];
assign s17_g5[21] = s18[21];
assign s17_g5[20] = s18[20];
assign s17_g5[19] = s18[19];
assign s17_g5[18] = 1'b0;
assign s17_g5[17] = s18[17];
assign s17_g5[16] = s18[16] ^ s18[18];
assign s17_g5[15] = s18[15] ^ s18[18];
assign s17_g5[14] = s18[14] ^ s18[18];
assign s17_g5[13] = s18[13] ^ s18[18];
assign s17_g5[12] = s18[12] ^ s18[18];
assign s17_g5[11] = s18[11] ^ s18[18];
assign s17_g5[10] = s18[10];
assign s17_g5[9]  = s18[9]  ^ s18[18];
assign s17_g5[8]  = s18[8]  ^ s18[18];
assign s17_g5[7]  = s18[7]  ^ s18[18];
assign s17_g5[6]  = s18[6];
assign s17_g5[5]  = s18[5]  ^ s18[18];
assign s17_g5[4]  = s18[4]  ^ s18[18];
assign s17_g5[3]  = s18[3];
assign s17_g5[2]  = s18[2]  ^ s18[18];
assign s17_g5[1]  = s18[1];
assign s17_g5[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s17_g6[31] = s18[31];
assign s17_g6[30] = s18[30];
assign s17_g6[29] = s18[29];
assign s17_g6[28] = s18[28];
assign s17_g6[27] = s18[27];
assign s17_g6[26] = s18[26];
assign s17_g6[25] = s18[25];
assign s17_g6[24] = s18[24];
assign s17_g6[23] = s18[23];
assign s17_g6[22] = s18[22];
assign s17_g6[21] = s18[21];
assign s17_g6[20] = s18[20];
assign s17_g6[19] = s18[19];
assign s17_g6[18] = 1'b0;
assign s17_g6[17] = s18[17] ^ s18[18];
assign s17_g6[16] = s18[16];
assign s17_g6[15] = s18[15] ^ s18[18];
assign s17_g6[14] = s18[14];
assign s17_g6[13] = s18[13];
assign s17_g6[12] = s18[12];
assign s17_g6[11] = s18[11] ^ s18[18];
assign s17_g6[10] = s18[10] ^ s18[18];
assign s17_g6[9]  = s18[9];
assign s17_g6[8]  = s18[8];
assign s17_g6[7]  = s18[7];
assign s17_g6[6]  = s18[6]  ^ s18[18];
assign s17_g6[5]  = s18[5]  ^ s18[18];
assign s17_g6[4]  = s18[4];
assign s17_g6[3]  = s18[3]  ^ s18[18];
assign s17_g6[2]  = s18[2]  ^ s18[18];
assign s17_g6[1]  = s18[1];
assign s17_g6[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s17_g7[31] = s18[31];
assign s17_g7[30] = s18[30];
assign s17_g7[29] = s18[29];
assign s17_g7[28] = s18[28];
assign s17_g7[27] = s18[27];
assign s17_g7[26] = s18[26];
assign s17_g7[25] = s18[25];
assign s17_g7[24] = s18[24];
assign s17_g7[23] = s18[23];
assign s17_g7[22] = s18[22];
assign s17_g7[21] = s18[21];
assign s17_g7[20] = s18[20];
assign s17_g7[19] = s18[19];
assign s17_g7[18] = 1'b0;
assign s17_g7[17] = s18[17];
assign s17_g7[16] = s18[16] ^ s18[18];
assign s17_g7[15] = s18[15] ^ s18[18];
assign s17_g7[14] = s18[14] ^ s18[18];
assign s17_g7[13] = s18[13] ^ s18[18];
assign s17_g7[12] = s18[12] ^ s18[18];
assign s17_g7[11] = s18[11];
assign s17_g7[10] = s18[10];
assign s17_g7[9]  = s18[9]  ^ s18[18];
assign s17_g7[8]  = s18[8];
assign s17_g7[7]  = s18[7]  ^ s18[18];
assign s17_g7[6]  = s18[6];
assign s17_g7[5]  = s18[5];
assign s17_g7[4]  = s18[4];
assign s17_g7[3]  = s18[3];
assign s17_g7[2]  = s18[2]  ^ s18[18];
assign s17_g7[1]  = s18[1];
assign s17_g7[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s17_g8[31] = s18[31];
assign s17_g8[30] = s18[30];
assign s17_g8[29] = s18[29];
assign s17_g8[28] = s18[28];
assign s17_g8[27] = s18[27];
assign s17_g8[26] = s18[26];
assign s17_g8[25] = s18[25];
assign s17_g8[24] = s18[24];
assign s17_g8[23] = s18[23];
assign s17_g8[22] = s18[22];
assign s17_g8[21] = s18[21];
assign s17_g8[20] = s18[20];
assign s17_g8[19] = s18[19];
assign s17_g8[18] = 1'b0;
assign s17_g8[17] = s18[17] ^ s18[18];
assign s17_g8[16] = s18[16] ^ s18[18];
assign s17_g8[15] = s18[15];
assign s17_g8[14] = s18[14];
assign s17_g8[13] = s18[13];
assign s17_g8[12] = s18[12] ^ s18[18];
assign s17_g8[11] = s18[11];
assign s17_g8[10] = s18[10] ^ s18[18];
assign s17_g8[9]  = s18[9];
assign s17_g8[8]  = s18[8]  ^ s18[18];
assign s17_g8[7]  = s18[7];
assign s17_g8[6]  = s18[6]  ^ s18[18];
assign s17_g8[5]  = s18[5];
assign s17_g8[4]  = s18[4];
assign s17_g8[3]  = s18[3]  ^ s18[18];
assign s17_g8[2]  = s18[2]  ^ s18[18];
assign s17_g8[1]  = s18[1];
assign s17_g8[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s17_g9[31] = s18[31];
assign s17_g9[30] = s18[30];
assign s17_g9[29] = s18[29];
assign s17_g9[28] = s18[28];
assign s17_g9[27] = s18[27];
assign s17_g9[26] = s18[26];
assign s17_g9[25] = s18[25];
assign s17_g9[24] = s18[24];
assign s17_g9[23] = s18[23];
assign s17_g9[22] = s18[22];
assign s17_g9[21] = s18[21];
assign s17_g9[20] = s18[20];
assign s17_g9[19] = s18[19];
assign s17_g9[18] = 1'b0;
assign s17_g9[17] = s18[17];
assign s17_g9[16] = s18[16] ^ s18[18];
assign s17_g9[15] = s18[15] ^ s18[18];
assign s17_g9[14] = s18[14] ^ s18[18];
assign s17_g9[13] = s18[13] ^ s18[18];
assign s17_g9[12] = s18[12] ^ s18[18];
assign s17_g9[11] = s18[11];
assign s17_g9[10] = s18[10] ^ s18[18];
assign s17_g9[9]  = s18[9]  ^ s18[18];
assign s17_g9[8]  = s18[8]  ^ s18[18];
assign s17_g9[7]  = s18[7];
assign s17_g9[6]  = s18[6];
assign s17_g9[5]  = s18[5];
assign s17_g9[4]  = s18[4]  ^ s18[18];
assign s17_g9[3]  = s18[3];
assign s17_g9[2]  = s18[2]  ^ s18[18];
assign s17_g9[1]  = s18[1];
assign s17_g9[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s17_g10[31] = s18[31];
assign s17_g10[30] = s18[30];
assign s17_g10[29] = s18[29];
assign s17_g10[28] = s18[28];
assign s17_g10[27] = s18[27];
assign s17_g10[26] = s18[26];
assign s17_g10[25] = s18[25];
assign s17_g10[24] = s18[24];
assign s17_g10[23] = s18[23];
assign s17_g10[22] = s18[22];
assign s17_g10[21] = s18[21];
assign s17_g10[20] = s18[20];
assign s17_g10[19] = s18[19];
assign s17_g10[18] = 1'b0;
assign s17_g10[17] = s18[17];
assign s17_g10[16] = s18[16];
assign s17_g10[15] = s18[15];
assign s17_g10[14] = s18[14];
assign s17_g10[13] = s18[13] ^ s18[18];
assign s17_g10[12] = s18[12] ^ s18[18];
assign s17_g10[11] = s18[11];
assign s17_g10[10] = s18[10] ^ s18[18];
assign s17_g10[9]  = s18[9]  ^ s18[18];
assign s17_g10[8]  = s18[8];
assign s17_g10[7]  = s18[7];
assign s17_g10[6]  = s18[6];
assign s17_g10[5]  = s18[5];
assign s17_g10[4]  = s18[4];
assign s17_g10[3]  = s18[3]  ^ s18[18];
assign s17_g10[2]  = s18[2]  ^ s18[18];
assign s17_g10[1]  = s18[1];
assign s17_g10[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s17_g11[31] = s18[31];
assign s17_g11[30] = s18[30];
assign s17_g11[29] = s18[29];
assign s17_g11[28] = s18[28];
assign s17_g11[27] = s18[27];
assign s17_g11[26] = s18[26];
assign s17_g11[25] = s18[25];
assign s17_g11[24] = s18[24];
assign s17_g11[23] = s18[23];
assign s17_g11[22] = s18[22];
assign s17_g11[21] = s18[21];
assign s17_g11[20] = s18[20];
assign s17_g11[19] = s18[19];
assign s17_g11[18] = 1'b0;
assign s17_g11[17] = s18[17] ^ s18[18];
assign s17_g11[16] = s18[16];
assign s17_g11[15] = s18[15] ^ s18[18];
assign s17_g11[14] = s18[14] ^ s18[18];
assign s17_g11[13] = s18[13];
assign s17_g11[12] = s18[12];
assign s17_g11[11] = s18[11] ^ s18[18];
assign s17_g11[10] = s18[10];
assign s17_g11[9]  = s18[9]  ^ s18[18];
assign s17_g11[8]  = s18[8]  ^ s18[18];
assign s17_g11[7]  = s18[7]  ^ s18[18];
assign s17_g11[6]  = s18[6];
assign s17_g11[5]  = s18[5]  ^ s18[18];
assign s17_g11[4]  = s18[4];
assign s17_g11[3]  = s18[3]  ^ s18[18];
assign s17_g11[2]  = s18[2]  ^ s18[18];
assign s17_g11[1]  = s18[1];
assign s17_g11[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s17_g12[31] = s18[31];
assign s17_g12[30] = s18[30];
assign s17_g12[29] = s18[29];
assign s17_g12[28] = s18[28];
assign s17_g12[27] = s18[27];
assign s17_g12[26] = s18[26];
assign s17_g12[25] = s18[25];
assign s17_g12[24] = s18[24];
assign s17_g12[23] = s18[23];
assign s17_g12[22] = s18[22];
assign s17_g12[21] = s18[21];
assign s17_g12[20] = s18[20];
assign s17_g12[19] = s18[19];
assign s17_g12[18] = 1'b0;
assign s17_g12[17] = s18[17] ^ s18[18];
assign s17_g12[16] = s18[16] ^ s18[18];
assign s17_g12[15] = s18[15];
assign s17_g12[14] = s18[14] ^ s18[18];
assign s17_g12[13] = s18[13];
assign s17_g12[12] = s18[12] ^ s18[18];
assign s17_g12[11] = s18[11];
assign s17_g12[10] = s18[10] ^ s18[18];
assign s17_g12[9]  = s18[9];
assign s17_g12[8]  = s18[8];
assign s17_g12[7]  = s18[7]  ^ s18[18];
assign s17_g12[6]  = s18[6];
assign s17_g12[5]  = s18[5]  ^ s18[18];
assign s17_g12[4]  = s18[4]  ^ s18[18];
assign s17_g12[3]  = s18[3]  ^ s18[18];
assign s17_g12[2]  = s18[2]  ^ s18[18];
assign s17_g12[1]  = s18[1];
assign s17_g12[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s17_g13[31] = s18[31];
assign s17_g13[30] = s18[30];
assign s17_g13[29] = s18[29];
assign s17_g13[28] = s18[28];
assign s17_g13[27] = s18[27];
assign s17_g13[26] = s18[26];
assign s17_g13[25] = s18[25];
assign s17_g13[24] = s18[24];
assign s17_g13[23] = s18[23];
assign s17_g13[22] = s18[22];
assign s17_g13[21] = s18[21];
assign s17_g13[20] = s18[20];
assign s17_g13[19] = s18[19];
assign s17_g13[18] = 1'b0;
assign s17_g13[17] = s18[17] ^ s18[18];
assign s17_g13[16] = s18[16];
assign s17_g13[15] = s18[15];
assign s17_g13[14] = s18[14] ^ s18[18];
assign s17_g13[13] = s18[13] ^ s18[18];
assign s17_g13[12] = s18[12] ^ s18[18];
assign s17_g13[11] = s18[11] ^ s18[18];
assign s17_g13[10] = s18[10] ^ s18[18];
assign s17_g13[9]  = s18[9]  ^ s18[18];
assign s17_g13[8]  = s18[8];
assign s17_g13[7]  = s18[7]  ^ s18[18];
assign s17_g13[6]  = s18[6]  ^ s18[18];
assign s17_g13[5]  = s18[5];
assign s17_g13[4]  = s18[4]  ^ s18[18];
assign s17_g13[3]  = s18[3]  ^ s18[18];
assign s17_g13[2]  = s18[2]  ^ s18[18];
assign s17_g13[1]  = s18[1];
assign s17_g13[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s17_g14[31] = s18[31];
assign s17_g14[30] = s18[30];
assign s17_g14[29] = s18[29];
assign s17_g14[28] = s18[28];
assign s17_g14[27] = s18[27];
assign s17_g14[26] = s18[26];
assign s17_g14[25] = s18[25];
assign s17_g14[24] = s18[24];
assign s17_g14[23] = s18[23];
assign s17_g14[22] = s18[22];
assign s17_g14[21] = s18[21];
assign s17_g14[20] = s18[20];
assign s17_g14[19] = s18[19];
assign s17_g14[18] = 1'b0;
assign s17_g14[17] = s18[17];
assign s17_g14[16] = s18[16] ^ s18[18];
assign s17_g14[15] = s18[15];
assign s17_g14[14] = s18[14];
assign s17_g14[13] = s18[13];
assign s17_g14[12] = s18[12] ^ s18[18];
assign s17_g14[11] = s18[11];
assign s17_g14[10] = s18[10];
assign s17_g14[9]  = s18[9]  ^ s18[18];
assign s17_g14[8]  = s18[8]  ^ s18[18];
assign s17_g14[7]  = s18[7]  ^ s18[18];
assign s17_g14[6]  = s18[6];
assign s17_g14[5]  = s18[5];
assign s17_g14[4]  = s18[4];
assign s17_g14[3]  = s18[3];
assign s17_g14[2]  = s18[2]  ^ s18[18];
assign s17_g14[1]  = s18[1];
assign s17_g14[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s17_g15[31] = s18[31];
assign s17_g15[30] = s18[30];
assign s17_g15[29] = s18[29];
assign s17_g15[28] = s18[28];
assign s17_g15[27] = s18[27];
assign s17_g15[26] = s18[26];
assign s17_g15[25] = s18[25];
assign s17_g15[24] = s18[24];
assign s17_g15[23] = s18[23];
assign s17_g15[22] = s18[22];
assign s17_g15[21] = s18[21];
assign s17_g15[20] = s18[20];
assign s17_g15[19] = s18[19];
assign s17_g15[18] = 1'b0;
assign s17_g15[17] = s18[17] ^ s18[18];
assign s17_g15[16] = s18[16] ^ s18[18];
assign s17_g15[15] = s18[15] ^ s18[18];
assign s17_g15[14] = s18[14] ^ s18[18];
assign s17_g15[13] = s18[13];
assign s17_g15[12] = s18[12];
assign s17_g15[11] = s18[11];
assign s17_g15[10] = s18[10];
assign s17_g15[9]  = s18[9];
assign s17_g15[8]  = s18[8]  ^ s18[18];
assign s17_g15[7]  = s18[7]  ^ s18[18];
assign s17_g15[6]  = s18[6];
assign s17_g15[5]  = s18[5]  ^ s18[18];
assign s17_g15[4]  = s18[4];
assign s17_g15[3]  = s18[3];
assign s17_g15[2]  = s18[2]  ^ s18[18];
assign s17_g15[1]  = s18[1];
assign s17_g15[0]  = s18[0];

///////////////////////////////////////////////////////////////////////////
// Stage 18 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s17 =
    (poly_sel == 4'd0)  ? s17_g0  :
    (poly_sel == 4'd1)  ? s17_g1  :
    (poly_sel == 4'd2)  ? s17_g2  :
    (poly_sel == 4'd3)  ? s17_g3  :
    (poly_sel == 4'd4)  ? s17_g4  :
    (poly_sel == 4'd5)  ? s17_g5  :
    (poly_sel == 4'd6)  ? s17_g6  :
    (poly_sel == 4'd7)  ? s17_g7  :
    (poly_sel == 4'd8)  ? s17_g8  :
    (poly_sel == 4'd9)  ? s17_g9  :
    (poly_sel == 4'd10) ? s17_g10 :
    (poly_sel == 4'd11) ? s17_g11 :
    (poly_sel == 4'd12) ? s17_g12 :
    (poly_sel == 4'd13) ? s17_g13 :
    (poly_sel == 4'd14) ? s17_g14 :
                          s17_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 17 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s16_g0;
wire [31:0] s16_g1;
wire [31:0] s16_g2;
wire [31:0] s16_g3;
wire [31:0] s16_g4;
wire [31:0] s16_g5;
wire [31:0] s16_g6;
wire [31:0] s16_g7;
wire [31:0] s16_g8;
wire [31:0] s16_g9;
wire [31:0] s16_g10;
wire [31:0] s16_g11;
wire [31:0] s16_g12;
wire [31:0] s16_g13;
wire [31:0] s16_g14;
wire [31:0] s16_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s16_g0[31] = s17[31];
assign s16_g0[30] = s17[30];
assign s16_g0[29] = s17[29];
assign s16_g0[28] = s17[28];
assign s16_g0[27] = s17[27];
assign s16_g0[26] = s17[26];
assign s16_g0[25] = s17[25];
assign s16_g0[24] = s17[24];
assign s16_g0[23] = s17[23];
assign s16_g0[22] = s17[22];
assign s16_g0[21] = s17[21];
assign s16_g0[20] = s17[20];
assign s16_g0[19] = s17[19];
assign s16_g0[18] = s17[18];
assign s16_g0[17] = 1'b0;
assign s16_g0[16] = s17[16];
assign s16_g0[15] = s17[15];
assign s16_g0[14] = s17[14] ^ s17[17];
assign s16_g0[13] = s17[13] ^ s17[17];
assign s16_g0[12] = s17[12];
assign s16_g0[11] = s17[11] ^ s17[17];
assign s16_g0[10] = s17[10];
assign s16_g0[9]  = s17[9]  ^ s17[17];
assign s16_g0[8]  = s17[8]  ^ s17[17];
assign s16_g0[7]  = s17[7]  ^ s17[17];
assign s16_g0[6]  = s17[6];
assign s16_g0[5]  = s17[5];
assign s16_g0[4]  = s17[4]  ^ s17[17];
assign s16_g0[3]  = s17[3];
assign s16_g0[2]  = s17[2];
assign s16_g0[1]  = s17[1]  ^ s17[17];
assign s16_g0[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s16_g1[31] = s17[31];
assign s16_g1[30] = s17[30];
assign s16_g1[29] = s17[29];
assign s16_g1[28] = s17[28];
assign s16_g1[27] = s17[27];
assign s16_g1[26] = s17[26];
assign s16_g1[25] = s17[25];
assign s16_g1[24] = s17[24];
assign s16_g1[23] = s17[23];
assign s16_g1[22] = s17[22];
assign s16_g1[21] = s17[21];
assign s16_g1[20] = s17[20];
assign s16_g1[19] = s17[19];
assign s16_g1[18] = s17[18];
assign s16_g1[17] = 1'b0;
assign s16_g1[16] = s17[16] ^ s17[17];
assign s16_g1[15] = s17[15];
assign s16_g1[14] = s17[14];
assign s16_g1[13] = s17[13] ^ s17[17];
assign s16_g1[12] = s17[12];
assign s16_g1[11] = s17[11] ^ s17[17];
assign s16_g1[10] = s17[10];
assign s16_g1[9]  = s17[9]  ^ s17[17];
assign s16_g1[8]  = s17[8];
assign s16_g1[7]  = s17[7];
assign s16_g1[6]  = s17[6]  ^ s17[17];
assign s16_g1[5]  = s17[5];
assign s16_g1[4]  = s17[4]  ^ s17[17];
assign s16_g1[3]  = s17[3];
assign s16_g1[2]  = s17[2]  ^ s17[17];
assign s16_g1[1]  = s17[1]  ^ s17[17];
assign s16_g1[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s16_g2[31] = s17[31];
assign s16_g2[30] = s17[30];
assign s16_g2[29] = s17[29];
assign s16_g2[28] = s17[28];
assign s16_g2[27] = s17[27];
assign s16_g2[26] = s17[26];
assign s16_g2[25] = s17[25];
assign s16_g2[24] = s17[24];
assign s16_g2[23] = s17[23];
assign s16_g2[22] = s17[22];
assign s16_g2[21] = s17[21];
assign s16_g2[20] = s17[20];
assign s16_g2[19] = s17[19];
assign s16_g2[18] = s17[18];
assign s16_g2[17] = 1'b0;
assign s16_g2[16] = s17[16] ^ s17[17];
assign s16_g2[15] = s17[15] ^ s17[17];
assign s16_g2[14] = s17[14];
assign s16_g2[13] = s17[13] ^ s17[17];
assign s16_g2[12] = s17[12];
assign s16_g2[11] = s17[11] ^ s17[17];
assign s16_g2[10] = s17[10];
assign s16_g2[9]  = s17[9];
assign s16_g2[8]  = s17[8]  ^ s17[17];
assign s16_g2[7]  = s17[7];
assign s16_g2[6]  = s17[6]  ^ s17[17];
assign s16_g2[5]  = s17[5]  ^ s17[17];
assign s16_g2[4]  = s17[4];
assign s16_g2[3]  = s17[3];
assign s16_g2[2]  = s17[2];
assign s16_g2[1]  = s17[1]  ^ s17[17];
assign s16_g2[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s16_g3[31] = s17[31];
assign s16_g3[30] = s17[30];
assign s16_g3[29] = s17[29];
assign s16_g3[28] = s17[28];
assign s16_g3[27] = s17[27];
assign s16_g3[26] = s17[26];
assign s16_g3[25] = s17[25];
assign s16_g3[24] = s17[24];
assign s16_g3[23] = s17[23];
assign s16_g3[22] = s17[22];
assign s16_g3[21] = s17[21];
assign s16_g3[20] = s17[20];
assign s16_g3[19] = s17[19];
assign s16_g3[18] = s17[18];
assign s16_g3[17] = 1'b0;
assign s16_g3[16] = s17[16];
assign s16_g3[15] = s17[15] ^ s17[17];
assign s16_g3[14] = s17[14];
assign s16_g3[13] = s17[13];
assign s16_g3[12] = s17[12] ^ s17[17];
assign s16_g3[11] = s17[11];
assign s16_g3[10] = s17[10] ^ s17[17];
assign s16_g3[9]  = s17[9];
assign s16_g3[8]  = s17[8]  ^ s17[17];
assign s16_g3[7]  = s17[7];
assign s16_g3[6]  = s17[6]  ^ s17[17];
assign s16_g3[5]  = s17[5]  ^ s17[17];
assign s16_g3[4]  = s17[4];
assign s16_g3[3]  = s17[3]  ^ s17[17];
assign s16_g3[2]  = s17[2];
assign s16_g3[1]  = s17[1]  ^ s17[17];
assign s16_g3[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s16_g4[31] = s17[31];
assign s16_g4[30] = s17[30];
assign s16_g4[29] = s17[29];
assign s16_g4[28] = s17[28];
assign s16_g4[27] = s17[27];
assign s16_g4[26] = s17[26];
assign s16_g4[25] = s17[25];
assign s16_g4[24] = s17[24];
assign s16_g4[23] = s17[23];
assign s16_g4[22] = s17[22];
assign s16_g4[21] = s17[21];
assign s16_g4[20] = s17[20];
assign s16_g4[19] = s17[19];
assign s16_g4[18] = s17[18];
assign s16_g4[17] = 1'b0;
assign s16_g4[16] = s17[16] ^ s17[17];
assign s16_g4[15] = s17[15];
assign s16_g4[14] = s17[14] ^ s17[17];
assign s16_g4[13] = s17[13];
assign s16_g4[12] = s17[12];
assign s16_g4[11] = s17[11];
assign s16_g4[10] = s17[10] ^ s17[17];
assign s16_g4[9]  = s17[9];
assign s16_g4[8]  = s17[8]  ^ s17[17];
assign s16_g4[7]  = s17[7];
assign s16_g4[6]  = s17[6];
assign s16_g4[5]  = s17[5]  ^ s17[17];
assign s16_g4[4]  = s17[4];
assign s16_g4[3]  = s17[3];
assign s16_g4[2]  = s17[2];
assign s16_g4[1]  = s17[1]  ^ s17[17];
assign s16_g4[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s16_g5[31] = s17[31];
assign s16_g5[30] = s17[30];
assign s16_g5[29] = s17[29];
assign s16_g5[28] = s17[28];
assign s16_g5[27] = s17[27];
assign s16_g5[26] = s17[26];
assign s16_g5[25] = s17[25];
assign s16_g5[24] = s17[24];
assign s16_g5[23] = s17[23];
assign s16_g5[22] = s17[22];
assign s16_g5[21] = s17[21];
assign s16_g5[20] = s17[20];
assign s16_g5[19] = s17[19];
assign s16_g5[18] = s17[18];
assign s16_g5[17] = 1'b0;
assign s16_g5[16] = s17[16];
assign s16_g5[15] = s17[15] ^ s17[17];
assign s16_g5[14] = s17[14] ^ s17[17];
assign s16_g5[13] = s17[13] ^ s17[17];
assign s16_g5[12] = s17[12] ^ s17[17];
assign s16_g5[11] = s17[11] ^ s17[17];
assign s16_g5[10] = s17[10] ^ s17[17];
assign s16_g5[9]  = s17[9];
assign s16_g5[8]  = s17[8]  ^ s17[17];
assign s16_g5[7]  = s17[7]  ^ s17[17];
assign s16_g5[6]  = s17[6]  ^ s17[17];
assign s16_g5[5]  = s17[5];
assign s16_g5[4]  = s17[4]  ^ s17[17];
assign s16_g5[3]  = s17[3]  ^ s17[17];
assign s16_g5[2]  = s17[2];
assign s16_g5[1]  = s17[1]  ^ s17[17];
assign s16_g5[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s16_g6[31] = s17[31];
assign s16_g6[30] = s17[30];
assign s16_g6[29] = s17[29];
assign s16_g6[28] = s17[28];
assign s16_g6[27] = s17[27];
assign s16_g6[26] = s17[26];
assign s16_g6[25] = s17[25];
assign s16_g6[24] = s17[24];
assign s16_g6[23] = s17[23];
assign s16_g6[22] = s17[22];
assign s16_g6[21] = s17[21];
assign s16_g6[20] = s17[20];
assign s16_g6[19] = s17[19];
assign s16_g6[18] = s17[18];
assign s16_g6[17] = 1'b0;
assign s16_g6[16] = s17[16] ^ s17[17];
assign s16_g6[15] = s17[15];
assign s16_g6[14] = s17[14] ^ s17[17];
assign s16_g6[13] = s17[13];
assign s16_g6[12] = s17[12];
assign s16_g6[11] = s17[11];
assign s16_g6[10] = s17[10] ^ s17[17];
assign s16_g6[9]  = s17[9]  ^ s17[17];
assign s16_g6[8]  = s17[8];
assign s16_g6[7]  = s17[7];
assign s16_g6[6]  = s17[6];
assign s16_g6[5]  = s17[5]  ^ s17[17];
assign s16_g6[4]  = s17[4]  ^ s17[17];
assign s16_g6[3]  = s17[3];
assign s16_g6[2]  = s17[2]  ^ s17[17];
assign s16_g6[1]  = s17[1]  ^ s17[17];
assign s16_g6[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s16_g7[31] = s17[31];
assign s16_g7[30] = s17[30];
assign s16_g7[29] = s17[29];
assign s16_g7[28] = s17[28];
assign s16_g7[27] = s17[27];
assign s16_g7[26] = s17[26];
assign s16_g7[25] = s17[25];
assign s16_g7[24] = s17[24];
assign s16_g7[23] = s17[23];
assign s16_g7[22] = s17[22];
assign s16_g7[21] = s17[21];
assign s16_g7[20] = s17[20];
assign s16_g7[19] = s17[19];
assign s16_g7[18] = s17[18];
assign s16_g7[17] = 1'b0;
assign s16_g7[16] = s17[16];
assign s16_g7[15] = s17[15] ^ s17[17];
assign s16_g7[14] = s17[14] ^ s17[17];
assign s16_g7[13] = s17[13] ^ s17[17];
assign s16_g7[12] = s17[12] ^ s17[17];
assign s16_g7[11] = s17[11] ^ s17[17];
assign s16_g7[10] = s17[10];
assign s16_g7[9]  = s17[9];
assign s16_g7[8]  = s17[8]  ^ s17[17];
assign s16_g7[7]  = s17[7];
assign s16_g7[6]  = s17[6]  ^ s17[17];
assign s16_g7[5]  = s17[5];
assign s16_g7[4]  = s17[4];
assign s16_g7[3]  = s17[3];
assign s16_g7[2]  = s17[2];
assign s16_g7[1]  = s17[1]  ^ s17[17];
assign s16_g7[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s16_g8[31] = s17[31];
assign s16_g8[30] = s17[30];
assign s16_g8[29] = s17[29];
assign s16_g8[28] = s17[28];
assign s16_g8[27] = s17[27];
assign s16_g8[26] = s17[26];
assign s16_g8[25] = s17[25];
assign s16_g8[24] = s17[24];
assign s16_g8[23] = s17[23];
assign s16_g8[22] = s17[22];
assign s16_g8[21] = s17[21];
assign s16_g8[20] = s17[20];
assign s16_g8[19] = s17[19];
assign s16_g8[18] = s17[18];
assign s16_g8[17] = 1'b0;
assign s16_g8[16] = s17[16] ^ s17[17];
assign s16_g8[15] = s17[15] ^ s17[17];
assign s16_g8[14] = s17[14];
assign s16_g8[13] = s17[13];
assign s16_g8[12] = s17[12];
assign s16_g8[11] = s17[11] ^ s17[17];
assign s16_g8[10] = s17[10];
assign s16_g8[9]  = s17[9]  ^ s17[17];
assign s16_g8[8]  = s17[8];
assign s16_g8[7]  = s17[7]  ^ s17[17];
assign s16_g8[6]  = s17[6];
assign s16_g8[5]  = s17[5]  ^ s17[17];
assign s16_g8[4]  = s17[4];
assign s16_g8[3]  = s17[3];
assign s16_g8[2]  = s17[2]  ^ s17[17];
assign s16_g8[1]  = s17[1]  ^ s17[17];
assign s16_g8[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s16_g9[31] = s17[31];
assign s16_g9[30] = s17[30];
assign s16_g9[29] = s17[29];
assign s16_g9[28] = s17[28];
assign s16_g9[27] = s17[27];
assign s16_g9[26] = s17[26];
assign s16_g9[25] = s17[25];
assign s16_g9[24] = s17[24];
assign s16_g9[23] = s17[23];
assign s16_g9[22] = s17[22];
assign s16_g9[21] = s17[21];
assign s16_g9[20] = s17[20];
assign s16_g9[19] = s17[19];
assign s16_g9[18] = s17[18];
assign s16_g9[17] = 1'b0;
assign s16_g9[16] = s17[16];
assign s16_g9[15] = s17[15] ^ s17[17];
assign s16_g9[14] = s17[14] ^ s17[17];
assign s16_g9[13] = s17[13] ^ s17[17];
assign s16_g9[12] = s17[12] ^ s17[17];
assign s16_g9[11] = s17[11] ^ s17[17];
assign s16_g9[10] = s17[10];
assign s16_g9[9]  = s17[9]  ^ s17[17];
assign s16_g9[8]  = s17[8]  ^ s17[17];
assign s16_g9[7]  = s17[7]  ^ s17[17];
assign s16_g9[6]  = s17[6];
assign s16_g9[5]  = s17[5];
assign s16_g9[4]  = s17[4];
assign s16_g9[3]  = s17[3]  ^ s17[17];
assign s16_g9[2]  = s17[2];
assign s16_g9[1]  = s17[1]  ^ s17[17];
assign s16_g9[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s16_g10[31] = s17[31];
assign s16_g10[30] = s17[30];
assign s16_g10[29] = s17[29];
assign s16_g10[28] = s17[28];
assign s16_g10[27] = s17[27];
assign s16_g10[26] = s17[26];
assign s16_g10[25] = s17[25];
assign s16_g10[24] = s17[24];
assign s16_g10[23] = s17[23];
assign s16_g10[22] = s17[22];
assign s16_g10[21] = s17[21];
assign s16_g10[20] = s17[20];
assign s16_g10[19] = s17[19];
assign s16_g10[18] = s17[18];
assign s16_g10[17] = 1'b0;
assign s16_g10[16] = s17[16];
assign s16_g10[15] = s17[15];
assign s16_g10[14] = s17[14];
assign s16_g10[13] = s17[13];
assign s16_g10[12] = s17[12] ^ s17[17];
assign s16_g10[11] = s17[11] ^ s17[17];
assign s16_g10[10] = s17[10];
assign s16_g10[9]  = s17[9]  ^ s17[17];
assign s16_g10[8]  = s17[8]  ^ s17[17];
assign s16_g10[7]  = s17[7];
assign s16_g10[6]  = s17[6];
assign s16_g10[5]  = s17[5];
assign s16_g10[4]  = s17[4];
assign s16_g10[3]  = s17[3];
assign s16_g10[2]  = s17[2]  ^ s17[17];
assign s16_g10[1]  = s17[1]  ^ s17[17];
assign s16_g10[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s16_g11[31] = s17[31];
assign s16_g11[30] = s17[30];
assign s16_g11[29] = s17[29];
assign s16_g11[28] = s17[28];
assign s16_g11[27] = s17[27];
assign s16_g11[26] = s17[26];
assign s16_g11[25] = s17[25];
assign s16_g11[24] = s17[24];
assign s16_g11[23] = s17[23];
assign s16_g11[22] = s17[22];
assign s16_g11[21] = s17[21];
assign s16_g11[20] = s17[20];
assign s16_g11[19] = s17[19];
assign s16_g11[18] = s17[18];
assign s16_g11[17] = 1'b0;
assign s16_g11[16] = s17[16] ^ s17[17];
assign s16_g11[15] = s17[15];
assign s16_g11[14] = s17[14] ^ s17[17];
assign s16_g11[13] = s17[13] ^ s17[17];
assign s16_g11[12] = s17[12];
assign s16_g11[11] = s17[11];
assign s16_g11[10] = s17[10] ^ s17[17];
assign s16_g11[9]  = s17[9];
assign s16_g11[8]  = s17[8]  ^ s17[17];
assign s16_g11[7]  = s17[7]  ^ s17[17];
assign s16_g11[6]  = s17[6]  ^ s17[17];
assign s16_g11[5]  = s17[5];
assign s16_g11[4]  = s17[4]  ^ s17[17];
assign s16_g11[3]  = s17[3];
assign s16_g11[2]  = s17[2]  ^ s17[17];
assign s16_g11[1]  = s17[1]  ^ s17[17];
assign s16_g11[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s16_g12[31] = s17[31];
assign s16_g12[30] = s17[30];
assign s16_g12[29] = s17[29];
assign s16_g12[28] = s17[28];
assign s16_g12[27] = s17[27];
assign s16_g12[26] = s17[26];
assign s16_g12[25] = s17[25];
assign s16_g12[24] = s17[24];
assign s16_g12[23] = s17[23];
assign s16_g12[22] = s17[22];
assign s16_g12[21] = s17[21];
assign s16_g12[20] = s17[20];
assign s16_g12[19] = s17[19];
assign s16_g12[18] = s17[18];
assign s16_g12[17] = 1'b0;
assign s16_g12[16] = s17[16] ^ s17[17];
assign s16_g12[15] = s17[15] ^ s17[17];
assign s16_g12[14] = s17[14];
assign s16_g12[13] = s17[13] ^ s17[17];
assign s16_g12[12] = s17[12];
assign s16_g12[11] = s17[11] ^ s17[17];
assign s16_g12[10] = s17[10];
assign s16_g12[9]  = s17[9]  ^ s17[17];
assign s16_g12[8]  = s17[8];
assign s16_g12[7]  = s17[7];
assign s16_g12[6]  = s17[6]  ^ s17[17];
assign s16_g12[5]  = s17[5];
assign s16_g12[4]  = s17[4]  ^ s17[17];
assign s16_g12[3]  = s17[3]  ^ s17[17];
assign s16_g12[2]  = s17[2]  ^ s17[17];
assign s16_g12[1]  = s17[1]  ^ s17[17];
assign s16_g12[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s16_g13[31] = s17[31];
assign s16_g13[30] = s17[30];
assign s16_g13[29] = s17[29];
assign s16_g13[28] = s17[28];
assign s16_g13[27] = s17[27];
assign s16_g13[26] = s17[26];
assign s16_g13[25] = s17[25];
assign s16_g13[24] = s17[24];
assign s16_g13[23] = s17[23];
assign s16_g13[22] = s17[22];
assign s16_g13[21] = s17[21];
assign s16_g13[20] = s17[20];
assign s16_g13[19] = s17[19];
assign s16_g13[18] = s17[18];
assign s16_g13[17] = 1'b0;
assign s16_g13[16] = s17[16] ^ s17[17];
assign s16_g13[15] = s17[15];
assign s16_g13[14] = s17[14];
assign s16_g13[13] = s17[13] ^ s17[17];
assign s16_g13[12] = s17[12] ^ s17[17];
assign s16_g13[11] = s17[11] ^ s17[17];
assign s16_g13[10] = s17[10] ^ s17[17];
assign s16_g13[9]  = s17[9]  ^ s17[17];
assign s16_g13[8]  = s17[8]  ^ s17[17];
assign s16_g13[7]  = s17[7];
assign s16_g13[6]  = s17[6]  ^ s17[17];
assign s16_g13[5]  = s17[5]  ^ s17[17];
assign s16_g13[4]  = s17[4];
assign s16_g13[3]  = s17[3]  ^ s17[17];
assign s16_g13[2]  = s17[2]  ^ s17[17];
assign s16_g13[1]  = s17[1]  ^ s17[17];
assign s16_g13[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s16_g14[31] = s17[31];
assign s16_g14[30] = s17[30];
assign s16_g14[29] = s17[29];
assign s16_g14[28] = s17[28];
assign s16_g14[27] = s17[27];
assign s16_g14[26] = s17[26];
assign s16_g14[25] = s17[25];
assign s16_g14[24] = s17[24];
assign s16_g14[23] = s17[23];
assign s16_g14[22] = s17[22];
assign s16_g14[21] = s17[21];
assign s16_g14[20] = s17[20];
assign s16_g14[19] = s17[19];
assign s16_g14[18] = s17[18];
assign s16_g14[17] = 1'b0;
assign s16_g14[16] = s17[16];
assign s16_g14[15] = s17[15] ^ s17[17];
assign s16_g14[14] = s17[14];
assign s16_g14[13] = s17[13];
assign s16_g14[12] = s17[12];
assign s16_g14[11] = s17[11] ^ s17[17];
assign s16_g14[10] = s17[10];
assign s16_g14[9]  = s17[9];
assign s16_g14[8]  = s17[8]  ^ s17[17];
assign s16_g14[7]  = s17[7]  ^ s17[17];
assign s16_g14[6]  = s17[6]  ^ s17[17];
assign s16_g14[5]  = s17[5];
assign s16_g14[4]  = s17[4];
assign s16_g14[3]  = s17[3];
assign s16_g14[2]  = s17[2];
assign s16_g14[1]  = s17[1]  ^ s17[17];
assign s16_g14[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s16_g15[31] = s17[31];
assign s16_g15[30] = s17[30];
assign s16_g15[29] = s17[29];
assign s16_g15[28] = s17[28];
assign s16_g15[27] = s17[27];
assign s16_g15[26] = s17[26];
assign s16_g15[25] = s17[25];
assign s16_g15[24] = s17[24];
assign s16_g15[23] = s17[23];
assign s16_g15[22] = s17[22];
assign s16_g15[21] = s17[21];
assign s16_g15[20] = s17[20];
assign s16_g15[19] = s17[19];
assign s16_g15[18] = s17[18];
assign s16_g15[17] = 1'b0;
assign s16_g15[16] = s17[16] ^ s17[17];
assign s16_g15[15] = s17[15] ^ s17[17];
assign s16_g15[14] = s17[14] ^ s17[17];
assign s16_g15[13] = s17[13] ^ s17[17];
assign s16_g15[12] = s17[12];
assign s16_g15[11] = s17[11];
assign s16_g15[10] = s17[10];
assign s16_g15[9]  = s17[9];
assign s16_g15[8]  = s17[8];
assign s16_g15[7]  = s17[7]  ^ s17[17];
assign s16_g15[6]  = s17[6]  ^ s17[17];
assign s16_g15[5]  = s17[5];
assign s16_g15[4]  = s17[4]  ^ s17[17];
assign s16_g15[3]  = s17[3];
assign s16_g15[2]  = s17[2];
assign s16_g15[1]  = s17[1]  ^ s17[17];
assign s16_g15[0]  = s17[0];

///////////////////////////////////////////////////////////////////////////
// Stage 17 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s16 =
    (poly_sel == 4'd0)  ? s16_g0  :
    (poly_sel == 4'd1)  ? s16_g1  :
    (poly_sel == 4'd2)  ? s16_g2  :
    (poly_sel == 4'd3)  ? s16_g3  :
    (poly_sel == 4'd4)  ? s16_g4  :
    (poly_sel == 4'd5)  ? s16_g5  :
    (poly_sel == 4'd6)  ? s16_g6  :
    (poly_sel == 4'd7)  ? s16_g7  :
    (poly_sel == 4'd8)  ? s16_g8  :
    (poly_sel == 4'd9)  ? s16_g9  :
    (poly_sel == 4'd10) ? s16_g10 :
    (poly_sel == 4'd11) ? s16_g11 :
    (poly_sel == 4'd12) ? s16_g12 :
    (poly_sel == 4'd13) ? s16_g13 :
    (poly_sel == 4'd14) ? s16_g14 :
                          s16_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 16 Reduction
///////////////////////////////////////////////////////////////////////////
wire [31:0] s15;
wire [31:0] s15_g0;
wire [31:0] s15_g1;
wire [31:0] s15_g2;
wire [31:0] s15_g3;
wire [31:0] s15_g4;
wire [31:0] s15_g5;
wire [31:0] s15_g6;
wire [31:0] s15_g7;
wire [31:0] s15_g8;
wire [31:0] s15_g9;
wire [31:0] s15_g10;
wire [31:0] s15_g11;
wire [31:0] s15_g12;
wire [31:0] s15_g13;
wire [31:0] s15_g14;
wire [31:0] s15_g15;

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g0
///////////////////////////////////////////////////////////////////////////
assign s15_g0[31] = s16[31];
assign s15_g0[30] = s16[30];
assign s15_g0[29] = s16[29];
assign s15_g0[28] = s16[28];
assign s15_g0[27] = s16[27];
assign s15_g0[26] = s16[26];
assign s15_g0[25] = s16[25];
assign s15_g0[24] = s16[24];
assign s15_g0[23] = s16[23];
assign s15_g0[22] = s16[22];
assign s15_g0[21] = s16[21];
assign s15_g0[20] = s16[20];
assign s15_g0[19] = s16[19];
assign s15_g0[18] = s16[18];
assign s15_g0[17] = s16[17];
assign s15_g0[16] = 1'b0;
assign s15_g0[15] = s16[15];
assign s15_g0[14] = s16[14];
assign s15_g0[13] = s16[13] ^ s16[16];
assign s15_g0[12] = s16[12] ^ s16[16];
assign s15_g0[11] = s16[11];
assign s15_g0[10] = s16[10] ^ s16[16];
assign s15_g0[9]  = s16[9];
assign s15_g0[8]  = s16[8]  ^ s16[16];
assign s15_g0[7]  = s16[7]  ^ s16[16];
assign s15_g0[6]  = s16[6]  ^ s16[16];
assign s15_g0[5]  = s16[5];
assign s15_g0[4]  = s16[4];
assign s15_g0[3]  = s16[3]  ^ s16[16];
assign s15_g0[2]  = s16[2];
assign s15_g0[1]  = s16[1];
assign s15_g0[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g1
///////////////////////////////////////////////////////////////////////////
assign s15_g1[31] = s16[31];
assign s15_g1[30] = s16[30];
assign s15_g1[29] = s16[29];
assign s15_g1[28] = s16[28];
assign s15_g1[27] = s16[27];
assign s15_g1[26] = s16[26];
assign s15_g1[25] = s16[25];
assign s15_g1[24] = s16[24];
assign s15_g1[23] = s16[23];
assign s15_g1[22] = s16[22];
assign s15_g1[21] = s16[21];
assign s15_g1[20] = s16[20];
assign s15_g1[19] = s16[19];
assign s15_g1[18] = s16[18];
assign s15_g1[17] = s16[17];
assign s15_g1[16] = 1'b0;
assign s15_g1[15] = s16[15] ^ s16[16];
assign s15_g1[14] = s16[14];
assign s15_g1[13] = s16[13];
assign s15_g1[12] = s16[12] ^ s16[16];
assign s15_g1[11] = s16[11];
assign s15_g1[10] = s16[10] ^ s16[16];
assign s15_g1[9]  = s16[9];
assign s15_g1[8]  = s16[8]  ^ s16[16];
assign s15_g1[7]  = s16[7];
assign s15_g1[6]  = s16[6];
assign s15_g1[5]  = s16[5]  ^ s16[16];
assign s15_g1[4]  = s16[4];
assign s15_g1[3]  = s16[3]  ^ s16[16];
assign s15_g1[2]  = s16[2];
assign s15_g1[1]  = s16[1]  ^ s16[16];
assign s15_g1[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g2
///////////////////////////////////////////////////////////////////////////
assign s15_g2[31] = s16[31];
assign s15_g2[30] = s16[30];
assign s15_g2[29] = s16[29];
assign s15_g2[28] = s16[28];
assign s15_g2[27] = s16[27];
assign s15_g2[26] = s16[26];
assign s15_g2[25] = s16[25];
assign s15_g2[24] = s16[24];
assign s15_g2[23] = s16[23];
assign s15_g2[22] = s16[22];
assign s15_g2[21] = s16[21];
assign s15_g2[20] = s16[20];
assign s15_g2[19] = s16[19];
assign s15_g2[18] = s16[18];
assign s15_g2[17] = s16[17];
assign s15_g2[16] = 1'b0;
assign s15_g2[15] = s16[15] ^ s16[16];
assign s15_g2[14] = s16[14] ^ s16[16];
assign s15_g2[13] = s16[13];
assign s15_g2[12] = s16[12] ^ s16[16];
assign s15_g2[11] = s16[11];
assign s15_g2[10] = s16[10] ^ s16[16];
assign s15_g2[9]  = s16[9];
assign s15_g2[8]  = s16[8];
assign s15_g2[7]  = s16[7]  ^ s16[16];
assign s15_g2[6]  = s16[6];
assign s15_g2[5]  = s16[5]  ^ s16[16];
assign s15_g2[4]  = s16[4]  ^ s16[16];
assign s15_g2[3]  = s16[3];
assign s15_g2[2]  = s16[2];
assign s15_g2[1]  = s16[1];
assign s15_g2[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g3
///////////////////////////////////////////////////////////////////////////
assign s15_g3[31] = s16[31];
assign s15_g3[30] = s16[30];
assign s15_g3[29] = s16[29];
assign s15_g3[28] = s16[28];
assign s15_g3[27] = s16[27];
assign s15_g3[26] = s16[26];
assign s15_g3[25] = s16[25];
assign s15_g3[24] = s16[24];
assign s15_g3[23] = s16[23];
assign s15_g3[22] = s16[22];
assign s15_g3[21] = s16[21];
assign s15_g3[20] = s16[20];
assign s15_g3[19] = s16[19];
assign s15_g3[18] = s16[18];
assign s15_g3[17] = s16[17];
assign s15_g3[16] = 1'b0;
assign s15_g3[15] = s16[15];
assign s15_g3[14] = s16[14] ^ s16[16];
assign s15_g3[13] = s16[13];
assign s15_g3[12] = s16[12];
assign s15_g3[11] = s16[11] ^ s16[16];
assign s15_g3[10] = s16[10];
assign s15_g3[9]  = s16[9]  ^ s16[16];
assign s15_g3[8]  = s16[8];
assign s15_g3[7]  = s16[7]  ^ s16[16];
assign s15_g3[6]  = s16[6];
assign s15_g3[5]  = s16[5]  ^ s16[16];
assign s15_g3[4]  = s16[4]  ^ s16[16];
assign s15_g3[3]  = s16[3];
assign s15_g3[2]  = s16[2]  ^ s16[16];
assign s15_g3[1]  = s16[1];
assign s15_g3[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g4
///////////////////////////////////////////////////////////////////////////
assign s15_g4[31] = s16[31];
assign s15_g4[30] = s16[30];
assign s15_g4[29] = s16[29];
assign s15_g4[28] = s16[28];
assign s15_g4[27] = s16[27];
assign s15_g4[26] = s16[26];
assign s15_g4[25] = s16[25];
assign s15_g4[24] = s16[24];
assign s15_g4[23] = s16[23];
assign s15_g4[22] = s16[22];
assign s15_g4[21] = s16[21];
assign s15_g4[20] = s16[20];
assign s15_g4[19] = s16[19];
assign s15_g4[18] = s16[18];
assign s15_g4[17] = s16[17];
assign s15_g4[16] = 1'b0;
assign s15_g4[15] = s16[15] ^ s16[16];
assign s15_g4[14] = s16[14];
assign s15_g4[13] = s16[13] ^ s16[16];
assign s15_g4[12] = s16[12];
assign s15_g4[11] = s16[11];
assign s15_g4[10] = s16[10];
assign s15_g4[9]  = s16[9]  ^ s16[16];
assign s15_g4[8]  = s16[8];
assign s15_g4[7]  = s16[7]  ^ s16[16];
assign s15_g4[6]  = s16[6];
assign s15_g4[5]  = s16[5];
assign s15_g4[4]  = s16[4]  ^ s16[16];
assign s15_g4[3]  = s16[3];
assign s15_g4[2]  = s16[2];
assign s15_g4[1]  = s16[1];
assign s15_g4[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g5
///////////////////////////////////////////////////////////////////////////
assign s15_g5[31] = s16[31];
assign s15_g5[30] = s16[30];
assign s15_g5[29] = s16[29];
assign s15_g5[28] = s16[28];
assign s15_g5[27] = s16[27];
assign s15_g5[26] = s16[26];
assign s15_g5[25] = s16[25];
assign s15_g5[24] = s16[24];
assign s15_g5[23] = s16[23];
assign s15_g5[22] = s16[22];
assign s15_g5[21] = s16[21];
assign s15_g5[20] = s16[20];
assign s15_g5[19] = s16[19];
assign s15_g5[18] = s16[18];
assign s15_g5[17] = s16[17];
assign s15_g5[16] = 1'b0;
assign s15_g5[15] = s16[15];
assign s15_g5[14] = s16[14] ^ s16[16];
assign s15_g5[13] = s16[13] ^ s16[16];
assign s15_g5[12] = s16[12] ^ s16[16];
assign s15_g5[11] = s16[11] ^ s16[16];
assign s15_g5[10] = s16[10] ^ s16[16];
assign s15_g5[9]  = s16[9]  ^ s16[16];
assign s15_g5[8]  = s16[8];
assign s15_g5[7]  = s16[7]  ^ s16[16];
assign s15_g5[6]  = s16[6]  ^ s16[16];
assign s15_g5[5]  = s16[5]  ^ s16[16];
assign s15_g5[4]  = s16[4];
assign s15_g5[3]  = s16[3]  ^ s16[16];
assign s15_g5[2]  = s16[2]  ^ s16[16];
assign s15_g5[1]  = s16[1];
assign s15_g5[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g6
///////////////////////////////////////////////////////////////////////////
assign s15_g6[31] = s16[31];
assign s15_g6[30] = s16[30];
assign s15_g6[29] = s16[29];
assign s15_g6[28] = s16[28];
assign s15_g6[27] = s16[27];
assign s15_g6[26] = s16[26];
assign s15_g6[25] = s16[25];
assign s15_g6[24] = s16[24];
assign s15_g6[23] = s16[23];
assign s15_g6[22] = s16[22];
assign s15_g6[21] = s16[21];
assign s15_g6[20] = s16[20];
assign s15_g6[19] = s16[19];
assign s15_g6[18] = s16[18];
assign s15_g6[17] = s16[17];
assign s15_g6[16] = 1'b0;
assign s15_g6[15] = s16[15] ^ s16[16];
assign s15_g6[14] = s16[14];
assign s15_g6[13] = s16[13] ^ s16[16];
assign s15_g6[12] = s16[12];
assign s15_g6[11] = s16[11];
assign s15_g6[10] = s16[10];
assign s15_g6[9]  = s16[9]  ^ s16[16];
assign s15_g6[8]  = s16[8]  ^ s16[16];
assign s15_g6[7]  = s16[7];
assign s15_g6[6]  = s16[6];
assign s15_g6[5]  = s16[5];
assign s15_g6[4]  = s16[4]  ^ s16[16];
assign s15_g6[3]  = s16[3]  ^ s16[16];
assign s15_g6[2]  = s16[2];
assign s15_g6[1]  = s16[1]  ^ s16[16];
assign s15_g6[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g7
///////////////////////////////////////////////////////////////////////////
assign s15_g7[31] = s16[31];
assign s15_g7[30] = s16[30];
assign s15_g7[29] = s16[29];
assign s15_g7[28] = s16[28];
assign s15_g7[27] = s16[27];
assign s15_g7[26] = s16[26];
assign s15_g7[25] = s16[25];
assign s15_g7[24] = s16[24];
assign s15_g7[23] = s16[23];
assign s15_g7[22] = s16[22];
assign s15_g7[21] = s16[21];
assign s15_g7[20] = s16[20];
assign s15_g7[19] = s16[19];
assign s15_g7[18] = s16[18];
assign s15_g7[17] = s16[17];
assign s15_g7[16] = 1'b0;
assign s15_g7[15] = s16[15];
assign s15_g7[14] = s16[14] ^ s16[16];
assign s15_g7[13] = s16[13] ^ s16[16];
assign s15_g7[12] = s16[12] ^ s16[16];
assign s15_g7[11] = s16[11] ^ s16[16];
assign s15_g7[10] = s16[10] ^ s16[16];
assign s15_g7[9]  = s16[9];
assign s15_g7[8]  = s16[8];
assign s15_g7[7]  = s16[7]  ^ s16[16];
assign s15_g7[6]  = s16[6];
assign s15_g7[5]  = s16[5]  ^ s16[16];
assign s15_g7[4]  = s16[4];
assign s15_g7[3]  = s16[3];
assign s15_g7[2]  = s16[2];
assign s15_g7[1]  = s16[1];
assign s15_g7[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g8
///////////////////////////////////////////////////////////////////////////
assign s15_g8[31] = s16[31];
assign s15_g8[30] = s16[30];
assign s15_g8[29] = s16[29];
assign s15_g8[28] = s16[28];
assign s15_g8[27] = s16[27];
assign s15_g8[26] = s16[26];
assign s15_g8[25] = s16[25];
assign s15_g8[24] = s16[24];
assign s15_g8[23] = s16[23];
assign s15_g8[22] = s16[22];
assign s15_g8[21] = s16[21];
assign s15_g8[20] = s16[20];
assign s15_g8[19] = s16[19];
assign s15_g8[18] = s16[18];
assign s15_g8[17] = s16[17];
assign s15_g8[16] = 1'b0;
assign s15_g8[15] = s16[15] ^ s16[16];
assign s15_g8[14] = s16[14] ^ s16[16];
assign s15_g8[13] = s16[13];
assign s15_g8[12] = s16[12];
assign s15_g8[11] = s16[11];
assign s15_g8[10] = s16[10] ^ s16[16];
assign s15_g8[9]  = s16[9];
assign s15_g8[8]  = s16[8]  ^ s16[16];
assign s15_g8[7]  = s16[7];
assign s15_g8[6]  = s16[6]  ^ s16[16];
assign s15_g8[5]  = s16[5];
assign s15_g8[4]  = s16[4]  ^ s16[16];
assign s15_g8[3]  = s16[3];
assign s15_g8[2]  = s16[2];
assign s15_g8[1]  = s16[1]  ^ s16[16];
assign s15_g8[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g9
///////////////////////////////////////////////////////////////////////////
assign s15_g9[31] = s16[31];
assign s15_g9[30] = s16[30];
assign s15_g9[29] = s16[29];
assign s15_g9[28] = s16[28];
assign s15_g9[27] = s16[27];
assign s15_g9[26] = s16[26];
assign s15_g9[25] = s16[25];
assign s15_g9[24] = s16[24];
assign s15_g9[23] = s16[23];
assign s15_g9[22] = s16[22];
assign s15_g9[21] = s16[21];
assign s15_g9[20] = s16[20];
assign s15_g9[19] = s16[19];
assign s15_g9[18] = s16[18];
assign s15_g9[17] = s16[17];
assign s15_g9[16] = 1'b0;
assign s15_g9[15] = s16[15];
assign s15_g9[14] = s16[14] ^ s16[16];
assign s15_g9[13] = s16[13] ^ s16[16];
assign s15_g9[12] = s16[12] ^ s16[16];
assign s15_g9[11] = s16[11] ^ s16[16];
assign s15_g9[10] = s16[10] ^ s16[16];
assign s15_g9[9]  = s16[9];
assign s15_g9[8]  = s16[8]  ^ s16[16];
assign s15_g9[7]  = s16[7]  ^ s16[16];
assign s15_g9[6]  = s16[6]  ^ s16[16];
assign s15_g9[5]  = s16[5];
assign s15_g9[4]  = s16[4];
assign s15_g9[3]  = s16[3];
assign s15_g9[2]  = s16[2]  ^ s16[16];
assign s15_g9[1]  = s16[1];
assign s15_g9[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g10
///////////////////////////////////////////////////////////////////////////
assign s15_g10[31] = s16[31];
assign s15_g10[30] = s16[30];
assign s15_g10[29] = s16[29];
assign s15_g10[28] = s16[28];
assign s15_g10[27] = s16[27];
assign s15_g10[26] = s16[26];
assign s15_g10[25] = s16[25];
assign s15_g10[24] = s16[24];
assign s15_g10[23] = s16[23];
assign s15_g10[22] = s16[22];
assign s15_g10[21] = s16[21];
assign s15_g10[20] = s16[20];
assign s15_g10[19] = s16[19];
assign s15_g10[18] = s16[18];
assign s15_g10[17] = s16[17];
assign s15_g10[16] = 1'b0;
assign s15_g10[15] = s16[15];
assign s15_g10[14] = s16[14];
assign s15_g10[13] = s16[13];
assign s15_g10[12] = s16[12];
assign s15_g10[11] = s16[11] ^ s16[16];
assign s15_g10[10] = s16[10] ^ s16[16];
assign s15_g10[9]  = s16[9];
assign s15_g10[8]  = s16[8]  ^ s16[16];
assign s15_g10[7]  = s16[7]  ^ s16[16];
assign s15_g10[6]  = s16[6];
assign s15_g10[5]  = s16[5];
assign s15_g10[4]  = s16[4];
assign s15_g10[3]  = s16[3];
assign s15_g10[2]  = s16[2];
assign s15_g10[1]  = s16[1]  ^ s16[16];
assign s15_g10[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g11
///////////////////////////////////////////////////////////////////////////
assign s15_g11[31] = s16[31];
assign s15_g11[30] = s16[30];
assign s15_g11[29] = s16[29];
assign s15_g11[28] = s16[28];
assign s15_g11[27] = s16[27];
assign s15_g11[26] = s16[26];
assign s15_g11[25] = s16[25];
assign s15_g11[24] = s16[24];
assign s15_g11[23] = s16[23];
assign s15_g11[22] = s16[22];
assign s15_g11[21] = s16[21];
assign s15_g11[20] = s16[20];
assign s15_g11[19] = s16[19];
assign s15_g11[18] = s16[18];
assign s15_g11[17] = s16[17];
assign s15_g11[16] = 1'b0;
assign s15_g11[15] = s16[15] ^ s16[16];
assign s15_g11[14] = s16[14];
assign s15_g11[13] = s16[13] ^ s16[16];
assign s15_g11[12] = s16[12] ^ s16[16];
assign s15_g11[11] = s16[11];
assign s15_g11[10] = s16[10];
assign s15_g11[9]  = s16[9]  ^ s16[16];
assign s15_g11[8]  = s16[8];
assign s15_g11[7]  = s16[7]  ^ s16[16];
assign s15_g11[6]  = s16[6]  ^ s16[16];
assign s15_g11[5]  = s16[5]  ^ s16[16];
assign s15_g11[4]  = s16[4];
assign s15_g11[3]  = s16[3]  ^ s16[16];
assign s15_g11[2]  = s16[2];
assign s15_g11[1]  = s16[1]  ^ s16[16];
assign s15_g11[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g12
///////////////////////////////////////////////////////////////////////////
assign s15_g12[31] = s16[31];
assign s15_g12[30] = s16[30];
assign s15_g12[29] = s16[29];
assign s15_g12[28] = s16[28];
assign s15_g12[27] = s16[27];
assign s15_g12[26] = s16[26];
assign s15_g12[25] = s16[25];
assign s15_g12[24] = s16[24];
assign s15_g12[23] = s16[23];
assign s15_g12[22] = s16[22];
assign s15_g12[21] = s16[21];
assign s15_g12[20] = s16[20];
assign s15_g12[19] = s16[19];
assign s15_g12[18] = s16[18];
assign s15_g12[17] = s16[17];
assign s15_g12[16] = 1'b0;
assign s15_g12[15] = s16[15] ^ s16[16];
assign s15_g12[14] = s16[14] ^ s16[16];
assign s15_g12[13] = s16[13];
assign s15_g12[12] = s16[12] ^ s16[16];
assign s15_g12[11] = s16[11];
assign s15_g12[10] = s16[10] ^ s16[16];
assign s15_g12[9]  = s16[9];
assign s15_g12[8]  = s16[8]  ^ s16[16];
assign s15_g12[7]  = s16[7];
assign s15_g12[6]  = s16[6];
assign s15_g12[5]  = s16[5]  ^ s16[16];
assign s15_g12[4]  = s16[4];
assign s15_g12[3]  = s16[3]  ^ s16[16];
assign s15_g12[2]  = s16[2]  ^ s16[16];
assign s15_g12[1]  = s16[1]  ^ s16[16];
assign s15_g12[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g13
///////////////////////////////////////////////////////////////////////////
assign s15_g13[31] = s16[31];
assign s15_g13[30] = s16[30];
assign s15_g13[29] = s16[29];
assign s15_g13[28] = s16[28];
assign s15_g13[27] = s16[27];
assign s15_g13[26] = s16[26];
assign s15_g13[25] = s16[25];
assign s15_g13[24] = s16[24];
assign s15_g13[23] = s16[23];
assign s15_g13[22] = s16[22];
assign s15_g13[21] = s16[21];
assign s15_g13[20] = s16[20];
assign s15_g13[19] = s16[19];
assign s15_g13[18] = s16[18];
assign s15_g13[17] = s16[17];
assign s15_g13[16] = 1'b0;
assign s15_g13[15] = s16[15] ^ s16[16];
assign s15_g13[14] = s16[14];
assign s15_g13[13] = s16[13];
assign s15_g13[12] = s16[12] ^ s16[16];
assign s15_g13[11] = s16[11] ^ s16[16];
assign s15_g13[10] = s16[10] ^ s16[16];
assign s15_g13[9]  = s16[9]  ^ s16[16];
assign s15_g13[8]  = s16[8]  ^ s16[16];
assign s15_g13[7]  = s16[7]  ^ s16[16];
assign s15_g13[6]  = s16[6];
assign s15_g13[5]  = s16[5]  ^ s16[16];
assign s15_g13[4]  = s16[4]  ^ s16[16];
assign s15_g13[3]  = s16[3];
assign s15_g13[2]  = s16[2]  ^ s16[16];
assign s15_g13[1]  = s16[1]  ^ s16[16];
assign s15_g13[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g14
///////////////////////////////////////////////////////////////////////////
assign s15_g14[31] = s16[31];
assign s15_g14[30] = s16[30];
assign s15_g14[29] = s16[29];
assign s15_g14[28] = s16[28];
assign s15_g14[27] = s16[27];
assign s15_g14[26] = s16[26];
assign s15_g14[25] = s16[25];
assign s15_g14[24] = s16[24];
assign s15_g14[23] = s16[23];
assign s15_g14[22] = s16[22];
assign s15_g14[21] = s16[21];
assign s15_g14[20] = s16[20];
assign s15_g14[19] = s16[19];
assign s15_g14[18] = s16[18];
assign s15_g14[17] = s16[17];
assign s15_g14[16] = 1'b0;
assign s15_g14[15] = s16[15];
assign s15_g14[14] = s16[14] ^ s16[16];
assign s15_g14[13] = s16[13];
assign s15_g14[12] = s16[12];
assign s15_g14[11] = s16[11];
assign s15_g14[10] = s16[10] ^ s16[16];
assign s15_g14[9]  = s16[9];
assign s15_g14[8]  = s16[8];
assign s15_g14[7]  = s16[7]  ^ s16[16];
assign s15_g14[6]  = s16[6]  ^ s16[16];
assign s15_g14[5]  = s16[5]  ^ s16[16];
assign s15_g14[4]  = s16[4];
assign s15_g14[3]  = s16[3];
assign s15_g14[2]  = s16[2];
assign s15_g14[1]  = s16[1];
assign s15_g14[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 : Polynomial g15
///////////////////////////////////////////////////////////////////////////
assign s15_g15[31] = s16[31];
assign s15_g15[30] = s16[30];
assign s15_g15[29] = s16[29];
assign s15_g15[28] = s16[28];
assign s15_g15[27] = s16[27];
assign s15_g15[26] = s16[26];
assign s15_g15[25] = s16[25];
assign s15_g15[24] = s16[24];
assign s15_g15[23] = s16[23];
assign s15_g15[22] = s16[22];
assign s15_g15[21] = s16[21];
assign s15_g15[20] = s16[20];
assign s15_g15[19] = s16[19];
assign s15_g15[18] = s16[18];
assign s15_g15[17] = s16[17];
assign s15_g15[16] = 1'b0;
assign s15_g15[15] = s16[15] ^ s16[16];
assign s15_g15[14] = s16[14] ^ s16[16];
assign s15_g15[13] = s16[13] ^ s16[16];
assign s15_g15[12] = s16[12] ^ s16[16];
assign s15_g15[11] = s16[11];
assign s15_g15[10] = s16[10];
assign s15_g15[9]  = s16[9];
assign s15_g15[8]  = s16[8];
assign s15_g15[7]  = s16[7];
assign s15_g15[6]  = s16[6]  ^ s16[16];
assign s15_g15[5]  = s16[5]  ^ s16[16];
assign s15_g15[4]  = s16[4];
assign s15_g15[3]  = s16[3]  ^ s16[16];
assign s15_g15[2]  = s16[2];
assign s15_g15[1]  = s16[1];
assign s15_g15[0]  = s16[0]  ^ s16[16];

///////////////////////////////////////////////////////////////////////////
// Stage 16 Output Selection
///////////////////////////////////////////////////////////////////////////
assign s15 =
    (poly_sel == 4'd0)  ? s15_g0  :
    (poly_sel == 4'd1)  ? s15_g1  :
    (poly_sel == 4'd2)  ? s15_g2  :
    (poly_sel == 4'd3)  ? s15_g3  :
    (poly_sel == 4'd4)  ? s15_g4  :
    (poly_sel == 4'd5)  ? s15_g5  :
    (poly_sel == 4'd6)  ? s15_g6  :
    (poly_sel == 4'd7)  ? s15_g7  :
    (poly_sel == 4'd8)  ? s15_g8  :
    (poly_sel == 4'd9)  ? s15_g9  :
    (poly_sel == 4'd10) ? s15_g10 :
    (poly_sel == 4'd11) ? s15_g11 :
    (poly_sel == 4'd12) ? s15_g12 :
    (poly_sel == 4'd13) ? s15_g13 :
    (poly_sel == 4'd14) ? s15_g14 :
                          s15_g15;

///////////////////////////////////////////////////////////////////////////
// Final Output Assignment
///////////////////////////////////////////////////////////////////////////
assign out = s15[15:0];

endmodule
