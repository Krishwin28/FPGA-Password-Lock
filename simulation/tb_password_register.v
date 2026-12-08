`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 20:24:19
// Design Name: 
// Module Name: tb_password_register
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

module tb_password_register;

    reg clk;
    reg reset;
    reg enter;
    reg data_in;

    wire [3:0] password;

    // Instantiate the password register
    password_register uut (
        .clk(clk),
        .reset(reset),
        .enter(enter),
        .data_in(data_in),
        .password(password)
    );

    // Generate clock: 10 ns period
    always #5 clk = ~clk;

    initial begin

        // Initial values
        clk = 0;
        reset = 0;
        enter = 0;
        data_in = 0;

        // Test reset
        #10 reset = 1;
        #10 reset = 0;

        // Enter password 1011
        #5 data_in = 1; enter = 1;
        #10 data_in = 0;
        #10 data_in = 1;
        #10 data_in = 1;

        // Stop shifting
        #10 enter = 0;

        // Finish simulation
        #20 $finish;

    end

endmodule
