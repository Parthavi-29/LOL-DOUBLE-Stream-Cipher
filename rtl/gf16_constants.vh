`ifndef GF16_CONSTANTS_VH
`define GF16_CONSTANTS_VH

///////////////////////////////////////////////////////////////////////////////
// GF(2^16) Constants for LOL2.0-DOUBLE
///////////////////////////////////////////////////////////////////////////////

// Irreducible polynomial:
// x^16 + x^5 + x^3 + x + 1
`define GF16_POLY_G0   17'h135C9
`define GF16_POLY_G1   17'h1952B
`define GF16_POLY_G2   17'h1D4B1
`define GF16_POLY_G3   17'h14AB5
`define GF16_POLY_G4   17'h1A291
`define GF16_POLY_G5   17'h17EED
`define GF16_POLY_G6   17'h1A31B
`define GF16_POLY_G7   17'h17CA1
`define GF16_POLY_G8   17'h1C553
`define GF16_POLY_G9   17'h17DC5
`define GF16_POLY_G10  17'h10D83
`define GF16_POLY_G11  17'h1B2EB
`define GF16_POLY_G12  17'h1D52F
`define GF16_POLY_G13  17'h19FB7
`define GF16_POLY_G14  17'h144E1
`define GF16_POLY_G15  17'h1F069

// Frequently used field elements (Cleaned standard spaces)
`define GF16_ZERO  16'h0000
`define GF16_ONE   16'h0001
`define GF16_TWO   16'h0002
`define GF16_THREE 16'h0003
`define GF16_FOUR  16'h0004
`define GF16_FIVE  16'h0005

`endif // GF16_CONSTANTS_VH