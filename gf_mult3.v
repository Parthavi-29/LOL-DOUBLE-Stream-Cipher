`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// GF(2^8) Multiply by 3
//////////////////////////////////////////////////////////////////////////////////

module gf_mult3(
    input  wire [7:0] data_in,
    output wire [7:0] data_out
);

wire [7:0] mult2;

assign mult2 =
    data_in[7] ?
    ({data_in[6:0],1'b0} ^ 8'h1B) :
    {data_in[6:0],1'b0};

assign data_out = mult2 ^ data_in;

endmodule