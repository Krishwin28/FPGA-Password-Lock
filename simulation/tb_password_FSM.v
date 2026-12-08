//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.12.2026 11:20:43
// Design Name: 
// Module Name: tb_password_FSM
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

module tb_password_FSM;

reg clk;
reg reset;
reg enter;
reg match;
reg lock;

wire [3:0] state;
wire enable;
wire fail;
wire success;
wire green;
wire red;
wire yellow;

Password_FSM uut (
    .clk(clk),
    .reset(reset),
    .enter(enter),
    .match(match),
    .lock(lock),
    .state(state),
    .enable(enable),
    .fail(fail),
    .success(success),
    .green(green),
    .red(red),
    .yellow(yellow)
);

// Clock generation
always #5 clk = ~clk;

task press_enter;
begin
    @(negedge clk);
    enter = 1;
    @(negedge clk);
    enter = 0;
end
endtask

initial begin

    clk = 0;
    reset = 1;
    enter = 0;
    match = 0;
    lock = 0;

    // Test 1: Reset
    #12;
    reset = 0;

    // Test 2: Enter four bits
    press_enter();
    press_enter();
    press_enter();
    press_enter();

    // FSM automatically enters VERIFY
    @(negedge clk);

    // Test 3: Correct password
    match = 1;
    @(negedge clk);
    match = 0;

    // GRANTED returns to IDLE
    @(negedge clk);

    // Test 4: Enter another password
    press_enter();
    press_enter();
    press_enter();
    press_enter();

    @(negedge clk);

    // Test 5: Incorrect password
    match = 0;
    @(negedge clk);

    // ERROR returns to IDLE
    @(negedge clk);

    // Test 6: Enter another password
    press_enter();
    press_enter();
    press_enter();
    press_enter();

    @(negedge clk);

    // Test 7: Incorrect password with lock activated
    lock = 1;
    match = 0;

    @(negedge clk);

    // FSM should enter LOCKOUT
    @(negedge clk);

    // Test 8: Attempt to enter again
    enter = 1;
    @(negedge clk);
    enter = 0;

    // LOCKOUT should remain active

    #20;
    $finish;

end

endmodule

