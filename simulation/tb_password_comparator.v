//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 20:41:23
// Design Name: 
// Module Name: tb_password_comparator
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

module tb_password_comparator;

    reg [3:0] password;
    wire match;

    password_comparator uut (
        .password(password),
        .match(match)
    );

    initial begin

        password = 4'b0000;
        #10;

        password = 4'b1001;
        #10;

        password = 4'b1010;
        #10;

        password = 4'b1011;
        #10;

        password = 4'b1111;
        #10;

        $finish;

    end

endmodule

