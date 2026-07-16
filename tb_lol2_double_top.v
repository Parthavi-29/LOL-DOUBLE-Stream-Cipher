`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// Project     : LOL2.0-DOUBLE Stream Cipher
// Module      : tb_lol2_double_top
// Description : Paper Known-Answer Testbench for LOL-DOUBLE
//////////////////////////////////////////////////////////////////////////////////

module tb_lol2_double_top;

//////////////////////////////////////////////////////////
// Testbench Signals
//////////////////////////////////////////////////////////

reg clk;
reg rst;
reg start;

reg  [255:0] key;
reg  [255:0] iv;

wire [255:0] keystream;
wire         init_done;

//////////////////////////////////////////////////////////
// Expected Paper Keystream Blocks Z[t=0..15]
//////////////////////////////////////////////////////////

reg [255:0] expected_z [0:15];

integer i;

//////////////////////////////////////////////////////////
// DUT
//////////////////////////////////////////////////////////

lol2_double_top dut (
    .clk        (clk),
    .rst        (rst),
    .start      (start),
    .key        (key),
    .iv         (iv),
    .keystream  (keystream),
    .init_done  (init_done)
);

//////////////////////////////////////////////////////////
// Clock: 100 MHz
//////////////////////////////////////////////////////////

always #5 clk = ~clk;

//////////////////////////////////////////////////////////
// Test Vector Initialization
//////////////////////////////////////////////////////////

initial begin

    //////////////////////////////////////////////////////////
    // Paper LOL-DOUBLE Key / IV
    //////////////////////////////////////////////////////////

    key = 256'h4E38400881C1DCAA8768DFDE6349F59B4E16C02B329358AD3119C4941D158527;

    iv  = 256'h30621B2944F7CD9AB46D3F5DA83B0B488EFDD11997F0B5F13976DDD2AD97F626;

    //////////////////////////////////////////////////////////
    // Paper output keystream Z's for t=0..15
    //////////////////////////////////////////////////////////

    expected_z[0]  = 256'h504139FCFE3B74498A17DEE65891D4433FE2C511968A94A68F96DEAE5AA82C2D;
    expected_z[1]  = 256'h3FE8CFA902E1599579FB009900690D4A841FC93AB1FDE1A864D1429C48B2EE13;
    expected_z[2]  = 256'hE4BB97D35A3D9B51DF9E2A72FEDCC5C9BB5FCECA6336DD893D88472C9530B4B1;
    expected_z[3]  = 256'h4BF75ACC40BA649F79B6E23637A00443AFE333FFAE54E3C54512D2EAF3811B63;
    expected_z[4]  = 256'hC65CCE9DA5831432EDBA40ECB8301077555403D5DEF26146E2B3C3D0B8576B15;
    expected_z[5]  = 256'h4DF78696AB64D4CAB11816F48C87C74B396F53A85748F37BDE83F78B264290A5;
    expected_z[6]  = 256'h202A8E91C46F2DC66C21904202364D31D9EF5F5338B553EBD2815A8ED146726D;
    expected_z[7]  = 256'hE3745D6FA0925201F4F1EA2544D66265BF2F462ED9C13443F1319013C1D1100F;
    expected_z[8]  = 256'h8F53DC7C5AF3C556D3084527C5076645AA591CF31B794614494BA7423413CEB8;
    expected_z[9]  = 256'hDCDFA42D935A9E01D48E90B79E9EF38A537E9BAF6299C3BD001F774AF826073A;
    expected_z[10] = 256'h7587C87AC0BC72E85CF46FE37FED5808DB1F766AF479DB78EDCC45DDE20322D5;
    expected_z[11] = 256'h5A92EF353EB777A9B5E8C17BC9E21E75AB8310F703DCC1B2E32E5FA8121A002E;
    expected_z[12] = 256'hC7CF804AF93918A56C5FACA26E1BB1768A912E81C15E18ACDF52D66813876E1F;
    expected_z[13] = 256'h8F535395CE9B95689801C0BD3775456CA424AE601FEC0715FA8616EE90D58A6F;
    expected_z[14] = 256'h0C404E234DC499A1740A1FCA44B6DDAD020436228DD9C7E6F8342C1B391FA8A6;
    expected_z[15] = 256'hB9562AAFECD91F798236E618D8A2D6FB58D0A09D521442A3B235C35D7F6CF553;

end

//////////////////////////////////////////////////////////
// Main Test Sequence
//////////////////////////////////////////////////////////

initial begin
    i = 0; 

    clk   = 1'b0;
    rst   = 1'b1;
    start = 1'b0;

    //////////////////////////////////////////////////////////
    // Reset
    //////////////////////////////////////////////////////////

    repeat (3) @(posedge clk);

    // Deassert reset on negative edge so it is stable before next posedge
    @(negedge clk);
    rst = 1'b0;

    //////////////////////////////////////////////////////////
    // Start pulse
    //////////////////////////////////////////////////////////

    @(negedge clk);
    start = 1'b1;

    @(negedge clk);
    start = 1'b0;

    //////////////////////////////////////////////////////////
    // Wait for initialization complete
    //
    // IMPORTANT:
    // Do NOT wait using @(posedge clk) loop here.
    // That samples one clock late and causes Z[1] to be checked as Z[0].
    //////////////////////////////////////////////////////////

    fork
        begin : timeout_block
            repeat (100) @(posedge clk);
            $display("[FAIL] init_done was not asserted within timeout.");
            $fatal;
        end

        begin : wait_done_block
            wait (init_done === 1'b1);
            disable timeout_block;
        end
    join

    // Let combinational keystream settle in same init_done-valid cycle
    #1;

    $display("[INFO] Initialization complete.");
    $display("[INFO] Starting paper KAT comparison.");

    //////////////////////////////////////////////////////////
    // Check Z[0] immediately when init_done is high
    //////////////////////////////////////////////////////////

    if (keystream !== expected_z[0]) begin
        $display("[FAIL] Z[0] mismatch");
        $display("Expected: %h", expected_z[0]);
        $display("Got     : %h", keystream);
        $fatal;
    end else begin
        $display("[PASS] Z[0] = %h", keystream);
    end

    //////////////////////////////////////////////////////////
    // Check Z[1]..Z[15]
    //////////////////////////////////////////////////////////

    for (i = 1; i < 16; i = i + 1) begin

        @(posedge clk);
        #1;

        if (keystream !== expected_z[i]) begin
            $display("[FAIL] Z[%0d] mismatch", i);
            $display("Expected: %h", expected_z[i]);
            $display("Got     : %h", keystream);
            $fatal;
        end else begin
            $display("[PASS] Z[%0d] = %h", i, keystream);
        end

    end

    $display("[PASS] LOL-DOUBLE paper known-answer test passed.");
    $finish;

end

endmodule