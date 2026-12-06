`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.12.2026 11:14:16
// Design Name: 
// Module Name: password_FSM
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



module password_FSM (
    input wire clk,
    input wire reset,
    input wire enter,
    input wire match,
    input wire lock,

    output reg [3:0] state,
    output reg enable,
    output wire fail,
    output wire success,
    output wire green,
    output wire red,
    output wire yellow
);

// State definitions
localparam S0 = 4'b0000;
localparam S1 = 4'b0001;
localparam S2 = 4'b0010;
localparam S3 = 4'b0011;
localparam S4 = 4'b0100;
localparam S5 = 4'b0101;
localparam S6 = 4'b0110;
localparam S7 = 4'b0111;
localparam S8 = 4'b1000;

// State register
always @(posedge clk or posedge reset) begin

    if (reset)
        state <= S0;

    else begin

        case (state)

            S0: begin
                if (enter)
                    state <= S1;
            end

            S1: begin
                if (enter)
                    state <= S2;
            end

            S2: begin
                if (enter)
                    state <= S3;
            end

            S3: begin
                if (enter)
                    state <= S4;
            end

            S4: begin
                state <= S5;
            end

            S5: begin
                if (match)
                    state <= S6;
                else
                    state <= S7;
            end

            S6: begin
                state <= S0;
            end

            S7: begin
                if (lock)
                    state <= S8;
                else
                    state <= S0;
            end

            S8: begin
                state <= S8;
            end

            default: begin
                state <= S0;
            end

        endcase

    end

end

// Output logic
always @(*) begin

    enable = 1'b0;

    case (state)

        S0, S1, S2, S3, S4:
            enable = 1'b1;

        default:
            enable = 1'b0;

    endcase

end

// Status signals
assign fail    = (state == S5) && !match;
assign success = (state == S6);

assign green  = (state == S6);
assign red    = (state == S7);
assign yellow = (state == S8);

endmodule

