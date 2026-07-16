`timescale 1ns / 1ps

`include "lol2_defines.vh"

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : lfsr_double
// Description : Linear Feedback Shift Register Layer with 256-bit Mapping
//////////////////////////////////////////////////////////////////////////////////

module lfsr_double (

    input  wire                 clk,

    input  wire                 rst,

    input  wire                 update_en,

    input  wire                 init_done,

    input  wire [`REG_W-1:0]    z0,

    input  wire [`REG_W-1:0]    z1,

    input  wire [`REG_W-1:0]    key_low,

    input  wire [`REG_W-1:0]    key_high,

    input  wire                 last_init_round,

    output wire [`REG_W-1:0]    l0_out,

    output wire [`REG_W-1:0]    l1_out,

    output wire [`REG_W-1:0]    h0_out,

    output wire [`REG_W-1:0]    h1_out,

    output wire [`REG_W-1:0]    f0_out,

    output wire [`REG_W-1:0]    f1_out

);

///////////////////////////////////////////////////////////////////////////
// LFSR Internal Registers
///////////////////////////////////////////////////////////////////////////

reg [`REG_W-1:0] l0;
reg [`REG_W-1:0] l1;
reg [`REG_W-1:0] h0;
reg [`REG_W-1:0] h1;

///////////////////////////////////////////////////////////////////////////
// Internal Bus Signals
///////////////////////////////////////////////////////////////////////////

wire [255:0] lambda_out;
wire [255:0] sigma_out;
wire [255:0] feedback;

wire [127:0] feedback1;
wire [127:0] feedback0;

wire [255:0] H;
wire [255:0] L;

assign H = {h1, h0};
assign L = {l1, l0};

///////////////////////////////////////////////////////////////////////////
// Lambda Transform
///////////////////////////////////////////////////////////////////////////

lambda256 u_lambda(
    .state_in(H),
    .state_out(lambda_out)
);

///////////////////////////////////////////////////////////////////////////
// Sigma Transform
///////////////////////////////////////////////////////////////////////////

sigma256 u_sigma(
    .state_in(L),
    .state_out(sigma_out)
);

///////////////////////////////////////////////////////////////////////////
// Feedback
///////////////////////////////////////////////////////////////////////////

assign feedback  = lambda_out ^ sigma_out;

assign feedback1 = feedback[255:128];
assign feedback0 = feedback[127:0];

///////////////////////////////////////////////////////////////////////////
// Synchronous LFSR Register Updates
///////////////////////////////////////////////////////////////////////////

always @(posedge clk) begin

    if (rst) begin

        l0 <= {`REG_W{1'b0}};
        l1 <= {`REG_W{1'b0}};
        h0 <= {`REG_W{1'b0}};
        h1 <= {`REG_W{1'b0}};

    end 

    else if (update_en) begin

        // L' = H
        l1 <= h1;
        l0 <= h0;

        if (!init_done) begin

            if (last_init_round) begin

                // Final initialization round:
                // H1' = F1 ^ Z0 ^ Kh
                // H0' = F0 ^ Z1 ^ Kl
                h1 <= feedback1 ^ z0 ^ key_high;
                h0 <= feedback0 ^ z1 ^ key_low;

            end 

            else begin

                // Normal initialization round:
                // H1' = F1 ^ Z0
                // H0' = F0 ^ Z1
                h1 <= feedback1 ^ z0;
                h0 <= feedback0 ^ z1;

            end

        end 

        else begin

            // Keystream generation:
            // H1' = F1
            // H0' = F0
            h1 <= feedback1;
            h0 <= feedback0;

        end

    end

end

///////////////////////////////////////////////////////////////////////////
// Output Connections
///////////////////////////////////////////////////////////////////////////

assign l0_out = l0;
assign l1_out = l1;
assign h0_out = h0;
assign h1_out = h1;

assign f0_out = feedback0;
assign f1_out = feedback1;

endmodule