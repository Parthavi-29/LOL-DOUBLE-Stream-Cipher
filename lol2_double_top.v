
`timescale 1ns / 1ps
`include "lol2_defines.vh"

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : lol2_double_top
// Description : Top-Level Structural Integration Wrapper
// Target      : Vivado / Cadence / FPGA Compatible
//////////////////////////////////////////////////////////////////////////////////

module lol2_double_top (
    input  wire                 clk,
    input  wire                 rst,
    input  wire                 start,

    input  wire [`KEY_W-1:0]    key,
    input  wire [`IV_W-1:0]     iv,

    output wire [`OUTPUT_W-1:0] keystream,
    output wire                 init_done,
    output wire                  keystream_valid
);

///////////////////////////////////////////////////////////////////////////
// Interconnect Signal Wires
///////////////////////////////////////////////////////////////////////////

// LFSR State Connections
wire update_en;
wire [`REG_W-1:0] l0;
wire [`REG_W-1:0] l1;
wire [`REG_W-1:0] h0;
wire [`REG_W-1:0] h1;

// NFSR State Connections
wire [`REG_W-1:0] n0;
wire [`REG_W-1:0] n1;

// FSM State Connections
wire [`REG_W-1:0] s0;
wire [`REG_W-1:0] s1;
wire [`REG_W-1:0] s2;
wire [`REG_W-1:0] s3;

// Control Pipeline Connections
wire last_init_round;
wire load_state;

wire [`REG_W-1:0] f0;
wire [`REG_W-1:0] f1;

///////////////////////////////////////////////////////////////////////////
// Initialization Controller Instantiation
///////////////////////////////////////////////////////////////////////////
init_controller u_init_controller (
    .clk(clk),
    .rst(rst),
    .start(start),
    .init_done(init_done),
    .last_init_round(last_init_round),
    .load_state(load_state),
    .update_en(update_en)
);

///////////////////////////////////////////////////////////////////////////
// Linear Feedback Shift Register (LFSR) Instantiation
///////////////////////////////////////////////////////////////////////////
lfsr_double u_lfsr (
    .clk(clk),
    .rst(rst),
    .update_en(update_en),
    .init_done(init_done),

    .z0(keystream[255:128]),
    .z1(keystream[127:0]),

    .key_low(key[127:0]),
    .key_high(key[255:128]),

    .last_init_round(last_init_round),

    .l0_out(l0),
    .l1_out(l1),
    .h0_out(h0),
    .h1_out(h1),

    .f0_out(f0),
    .f1_out(f1)
);
///////////////////////////////////////////////////////////////////////////
// Non-Linear Feedback Shift Register (NFSR) Instantiation
///////////////////////////////////////////////////////////////////////////
nfsr_double u_nfsr (
    .clk(clk),
    .rst(rst),
    .update_en(update_en),
    .init_done(init_done),

    .l0(l0),
    .l1(l1),

    .z0(keystream[255:128]),
    .z1(keystream[127:0]),

    .n0_out(n0),
    .n1_out(n1)
);

///////////////////////////////////////////////////////////////////////////
// Finite State Machine Core (FSM) Instantiation
///////////////////////////////////////////////////////////////////////////
fsm_double u_fsm (
    .clk(clk),
    .rst(rst),

    .f0(f0),
    .f1(f1),

    .iv_low(iv[127:0]),
    .iv_high(iv[255:128]),

    .key_low(key[127:0]),
    .key_high(key[255:128]),

    .load_state(load_state),
    .update_en(update_en),

    .s0_out(s0),
    .s1_out(s1),
    .s2_out(s2),
    .s3_out(s3)
);

///////////////////////////////////////////////////////////////////////////
// Keystream Filter Generator Instantiation
///////////////////////////////////////////////////////////////////////////
keystream_gen u_keystream (
    .l0(l0),
    .l1(l1),
    .n0(n0),
    .n1(n1),
    .s0(s0),
    .s1(s1),
    .s2(s2),
    .s3(s3),
    .keystream(keystream)
);
assign keystream_valid = init_done;
endmodule