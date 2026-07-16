`timescale 1ns / 1ps
`include "lol2_defines.vh"

module fsm_double(
    input wire clk,
    input wire rst,
    input wire update_en,


    input wire [`REG_W-1:0] f0,
    input wire [`REG_W-1:0] f1,
    input wire [`REG_W-1:0] iv_low,
    input wire [`REG_W-1:0] iv_high,
    
    input wire [`REG_W-1:0] key_low,
    input wire [`REG_W-1:0] key_high,
    input wire load_state,

    output wire [`REG_W-1:0] s0_out,
    output wire [`REG_W-1:0] s1_out,
    output wire [`REG_W-1:0] s2_out,
    output wire [`REG_W-1:0] s3_out
    
);

reg [`REG_W-1:0] s0, s1, s2, s3;
wire [`REG_W-1:0] r0;
wire [`REG_W-1:0] g0;
wire [`REG_W-1:0] r2;
wire [`REG_W-1:0] g1;

// R(S0)
r_function R0 (
    .state_in(s0),
    .state_out(r0)
);

// G0 = R(S1)
r_function G0 (
    .state_in(s1),
    .state_out(g0)
);

// R(S2)
r_function R2 (
    .state_in(s2),
    .state_out(r2)
);

// G1 = R(S3)
r_function G1 (
    .state_in(s3),
    .state_out(g1)
);

always @(posedge clk) begin
    if (rst) begin
        s0 <= {`REG_W{1'b0}};
        s1 <= {`REG_W{1'b0}};
        s2 <= {`REG_W{1'b0}};
        s3 <= {`REG_W{1'b0}};
    end 
    else if (load_state) begin
        s0 <= iv_low;
        s1 <= iv_high;
        s2 <= key_low;
        s3 <= key_high;
    end
    else if (update_en) begin
        s0 <= s0 ^ f0 ^ g1;
        s1 <= s1 ^ r0;
        s2 <= s2 ^ f1 ^ g0;
        s3 <= s3 ^ r2;
    end
end
assign s0_out = s0; assign s1_out = s1;
assign s2_out = s2; assign s3_out = s3;

endmodule