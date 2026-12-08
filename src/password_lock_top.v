`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.12.2026 11:35:37
// Design Name: 
// Module Name: password_lock_top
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



module password_lock_top (

    input wire clk,
    input wire reset,
    input wire enter,
    input wire data_in,

    output wire [3:0] password,
    output wire [1:0] failure_count,
    output wire [3:0] state,

    output wire match,
    output wire lock,
    output wire enable,
    output wire fail,
    output wire success,

    output wire green,
    output wire red,
    output wire yellow
);

// Internal connection
wire register_enter;


// Only accept password bits when FSM allows entry
assign register_enter = enter & enable;


// 1. Password Register
password_register PR (
    .clk(clk),
    .reset(reset),
    .enter(register_enter),
    .data_in(data_in),
    .password(password)
);


// 2. Password Comparator
password_comparator PC (
    .password(password),
    .match(match)
);


// 3. Password FSM
password_FSM FSM (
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


// 4. Failure Counter
failure_counter FC (
    .clk(clk),
    .reset(reset),
    .fail(fail),
    .success(success),
    .count(failure_count),
    .lock(lock)
);

endmodule

