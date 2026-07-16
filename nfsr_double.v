`timescale 1ns / 1ps

`include "lol2_defines.vh"

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : nfsr_double
// Description : Nonlinear Feedback Shift Register Layer
//////////////////////////////////////////////////////////////////////////////////

module nfsr_double(
    input  wire                 clk,
    input  wire                 rst,
    input  wire                 update_en,

    input  wire [`REG_W-1:0]    l0,
    input  wire [`REG_W-1:0]    l1,

    input  wire                 init_done,

    input  wire [`REG_W-1:0]    z0,   // Z0, high 128-bit branch
    input  wire [`REG_W-1:0]    z1,   // Z1, low 128-bit branch

    output wire [`REG_W-1:0]    n0_out,
    output wire [`REG_W-1:0]    n1_out
);

reg [`REG_W-1:0] n0;
reg [`REG_W-1:0] n1;

wire [`REG_W-1:0] r0_out;
wire [`REG_W-1:0] r1_out;

r_function R0(
    .state_in  (n0),
    .state_out (r0_out)
);

r_function R1(
    .state_in  (n1),
    .state_out (r1_out)
);

always @(posedge clk) begin
    if (rst) begin
        n0 <= {`REG_W{1'b0}};
        n1 <= {`REG_W{1'b0}};
    end 
    else if (update_en) begin
        if (init_done) begin
            // Keystream generation:
            // N0' = R(N0) ^ L0
            // N1' = R(N1) ^ L1
            n0 <= r0_out ^ l0;
            n1 <= r1_out ^ l1;
        end 
        else begin
            // Initialization:
            // N0' = R(N0) ^ L0 ^ Z1
            // N1' = R(N1) ^ L1 ^ Z0
            n0 <= r0_out ^ l0 ^ z1;
            n1 <= r1_out ^ l1 ^ z0;
        end
    end
end

assign n0_out = n0;
assign n1_out = n1;

endmodule