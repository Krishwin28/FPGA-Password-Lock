`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 19:51:52
// Design Name: 
// Module Name: password_register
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


module password_register(
    input wire clk,
    input wire reset,
    input wire enter,
    input wire data_in,
    output reg [3:0] password
);

always @(posedge clk or posedge reset) begin
    if (reset) begin    
        password <= 4'b0000;
    end
    else if (enter) begin
        password <= {password[2:0],data_in};
    end
end
endmodule
