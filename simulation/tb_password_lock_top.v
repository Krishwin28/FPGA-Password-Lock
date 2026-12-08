`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.12.2026 11:54:06
// Design Name: 
// Module Name: tb_password_lock_top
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

module tb_password_lock_top;

reg clk;
reg reset;
reg enter;
reg data_in;

wire [3:0] password;
wire [1:0] failure_count;
wire [3:0] state;

wire match;
wire lock;
wire enable;
wire fail;
wire success;

wire green;
wire red;
wire yellow;


// Top-level module
password_lock_top uut (
    .clk(clk),
    .reset(reset),
    .enter(enter),
    .data_in(data_in),

    .password(password),
    .failure_count(failure_count),
    .state(state),

    .match(match),
    .lock(lock),
    .enable(enable),
    .fail(fail),
    .success(success),

    .green(green),
    .red(red),
    .yellow(yellow)
);


// Clock generation
always #5 clk = ~clk;


// Enter one password bit
task send_bit;
    input value;
    begin
        @(negedge clk);
        data_in = value;
        enter = 1;

        @(negedge clk);
        enter = 0;
    end
endtask


// Enter a complete 4-bit password
task send_password;
    input [3:0] code;
    integer i;
    begin
        for (i = 3; i >= 0; i = i - 1) begin
            send_bit(code[i]);
        end
    end
endtask


initial begin

    clk = 0;
    reset = 1;
    enter = 0;
    data_in = 0;

    // TEST 1: RESET
    #12;
    reset = 0;

    // TEST 2: CORRECT PASSWORD (1011)
    send_password(4'b1011);

    // Allow verification and success sequence
    repeat(3) @(posedge clk);
    #1;

    // TEST 3: FIRST INCORRECT PASSWORD
    send_password(4'b1001);

    repeat(3) @(posedge clk);
    #1;

    // TEST 4: SECOND INCORRECT PASSWORD
    send_password(4'b1100);

    repeat(3) @(posedge clk);
    #1;

    // TEST 5: THIRD INCORRECT PASSWORD
    send_password(4'b0000);

    repeat(3) @(posedge clk);
    #1;

    // TEST 6: ATTEMPT ENTRY DURING LOCKOUT
    send_password(4'b1011);

    repeat(5) @(posedge clk);
    #1;

    // TEST 7: RESET AFTER LOCKOUT
    reset = 1;
    #10;
    reset = 0;

    repeat(2) @(posedge clk);
    #1;

    $finish;

end

endmodule

