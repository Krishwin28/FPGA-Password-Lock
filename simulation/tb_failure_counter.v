//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.12.2026 01:39:50
// Design Name: 
// Module Name: tb_failure_counter
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



`timescale 1ns / 1ps

module tb_failure_counter;

reg clk;
reg reset;
reg fail;
reg success;

wire [1:0] count;
wire lock;

failure_counter uut (
    .clk(clk),
    .reset(reset),
    .fail(fail),
    .success(success),
    .count(count),
    .lock(lock)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 1;
    fail = 0;
    success = 0;

    // Test 1: Reset
    #10;
    reset = 0;

    // Test 2: First failure
    #10;
    fail = 1;
    #10;
    fail = 0;

    // Test 3: Second failure
    #10;
    fail = 1;
    #10;
    fail = 0;

    // Test 4: Third failure - Lockout
    #10;
    fail = 1;
    #10;
    fail = 0;

    // Test 5: Attempt another failure
    #10;
    fail = 1;
    #10;
    fail = 0;

    // Test 6: Successful password
    #10;
    success = 1;
    #10;
    success = 0;

    // Test 7: Reset
    #10;
    reset = 1;
    #10;
    reset = 0;

    #20;
    $finish;

end

endmodule

