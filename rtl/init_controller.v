`timescale 1ns / 1ps

`include "lol2_defines.vh"

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : init_controller
// Description : Correct IDLE -> LOAD -> INIT -> DONE controller
//////////////////////////////////////////////////////////////////////////////////

module init_controller (
    input  wire clk,
    input  wire rst,
    input  wire start,

    output reg  init_done,
    output reg  last_init_round,
    output reg  load_state,
    output reg  update_en
);

localparam ST_IDLE = 2'd0;
localparam ST_LOAD = 2'd1;
localparam ST_INIT = 2'd2;
localparam ST_DONE = 2'd3;

reg [1:0] state;
reg [1:0] next_state;

reg [7:0] init_counter;
reg [7:0] next_counter;

///////////////////////////////////////////////////////////////////////////
// State register
///////////////////////////////////////////////////////////////////////////

always @(posedge clk) begin
    if (rst) begin
        state        <= ST_IDLE;
        init_counter <= 8'd0;
    end 
    else begin
        state        <= next_state;
        init_counter <= next_counter;
    end
end

///////////////////////////////////////////////////////////////////////////
// Combinational next-state and output logic
///////////////////////////////////////////////////////////////////////////

always @* begin
    next_state   = state;
    next_counter = init_counter;

    load_state      = 1'b0;
    update_en       = 1'b0;
    init_done       = 1'b0;
    last_init_round = 1'b0;

    case (state)

        ST_IDLE: begin
            next_counter = 8'd0;

            if (start) begin
                next_state = ST_LOAD;
            end
        end

        ST_LOAD: begin
            // One cycle to load FSM with key/IV.
            // LFSR/NFSR/FSM update is disabled.
            load_state   = 1'b1;
            next_counter = 8'd0;
            next_state   = ST_INIT;
        end

        ST_INIT: begin
            // Exactly 12 initialization update cycles.
            update_en       = 1'b1;
            init_done       = 1'b0;
            last_init_round = (init_counter == (`INIT_ROUNDS - 1));

            if (init_counter == (`INIT_ROUNDS - 1)) begin
                next_state   = ST_DONE;
                next_counter = init_counter;
            end 
            else begin
                next_counter = init_counter + 1'b1;
            end
        end

        ST_DONE: begin
            init_done = 1'b1;
            update_en = 1'b1; // normal keystream generation updates enabled
        end

        default: begin
            next_state   = ST_IDLE;
            next_counter = 8'd0;
        end

    endcase
end

endmodule