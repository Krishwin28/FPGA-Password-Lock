`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 21:13:19
// Design Name: 
// Module Name: failure_counter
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



module failure_counter (
    input wire clk,
    input wire reset,
    input wire fail,
    input wire success,
    output reg [1:0] count,
    output wire lock
);

always @(posedge clk or posedge reset) begin

    if (reset) begin
        count <= 2'b00;
    end

    else if (success) begin
        count <= 2'b00;
    end

    else if (fail && !lock) begin
        count <= count + 1'b1;
    end

end

assign lock = (count == 2'b11);

endmodule
