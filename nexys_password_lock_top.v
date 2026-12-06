`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.12.2026 12:31:34
// Design Name: 
// Module Name: nexys_password_lock_top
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



module nexys_password_lock_top (
    input wire CLK100MHZ,
    input wire SW0,
    input wire BTNU,
    input wire BTNC,
    output wire LED16_R,
    output wire LED16_G,
    output wire LED16_B,
    output wire LED17_R,
    output wire LED17_G,
    output wire LED17_B,
    output wire [6:0] SEG,
    output wire DP,
    output wire [7:0] AN
);

// Debounced button signals
wire enter_button;
wire reset_button;

// Internal system signals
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

reg [2:0] digit_count;

// Debounce ENTER button
button_debounce ENTER_DB (
    .clk(CLK100MHZ),
    .button_in(BTNU),
    .button_out(enter_button)
);

// Debounce RESET button
button_debounce RESET_DB (
    .clk(CLK100MHZ),
    .button_in(BTNC),
    .button_out(reset_button)
);

// Generate one clock-cycle pulse for ENTER
reg enter_previous;
wire enter_pulse;

initial enter_previous = 1'b0;

always @(posedge CLK100MHZ) begin
    enter_previous <= enter_button;
end

assign enter_pulse = enter_button & ~enter_previous;

// Track the number of password bits entered
always @(posedge CLK100MHZ or posedge reset_button) begin
    if (reset_button) begin
        digit_count <= 0;
    end
    else if (enter_pulse && enable) begin
        if (digit_count == 4)
            digit_count <= 1;
        else
            digit_count <= digit_count + 1'b1;
    end
end

// Password register
password_register PR (
    .clk(CLK100MHZ),
    .reset(reset_button),
    .enter(enter_pulse & enable),
    .data_in(SW0),
    .password(password)
);

// Password comparator
password_comparator PC (
    .password(password),
    .match(match)
);

// Password FSM
password_FSM FSM (
    .clk(CLK100MHZ),
    .reset(reset_button),
    .enter(enter_pulse),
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

// Failure counter
failure_counter FC (
    .clk(CLK100MHZ),
    .reset(reset_button),
    .fail(fail),
    .success(success),
    .count(failure_count),
    .lock(lock)
);

// RGB LED status indicators
reg [26:0] led_timer;
reg green_led;
reg red_led;

always @(posedge CLK100MHZ or posedge reset_button) begin
    if (reset_button) begin
        led_timer <= 0;
        green_led <= 0;
        red_led <= 0;
    end
    else begin
        if (green) begin
            green_led <= 1;
            red_led <= 0;
            led_timer <= 27'd100000000;
        end
        else if (red) begin
            red_led <= 1;
            green_led <= 0;
            led_timer <= 27'd100000000;
        end
        else if (led_timer > 0) begin
            led_timer <= led_timer - 1'b1;

            if (led_timer == 1) begin
                green_led <= 0;
                red_led <= 0;
            end
        end
    end
end

// Both RGB LEDs display the same status colour
assign LED16_R = red_led | yellow;
assign LED16_G = green_led | yellow;
assign LED16_B = 1'b0;

assign LED17_R = red_led | yellow;
assign LED17_G = green_led | yellow;
assign LED17_B = 1'b0;

// Seven-segment display controller
seven_segment_display DISPLAY (
    .clk(CLK100MHZ),
    .password(password),
    .digit_count(digit_count),
    .SEG(SEG),
    .DP(DP),
    .AN(AN)
);

endmodule


// Button debounce module
module button_debounce (
    input wire clk,
    input wire button_in,
    output reg button_out
);

reg sync_1;
reg sync_2;

reg [20:0] counter;

initial begin
    sync_1 = 0;
    sync_2 = 0;
    button_out = 0;
    counter = 0;
end

always @(posedge clk) begin

    // Two-stage synchronizer
    sync_1 <= button_in;
    sync_2 <= sync_1;

    // Debouncing
    if (sync_2 == button_out) begin
        counter <= 0;
    end

    else if (counter == 21'd1999999) begin
        button_out <= sync_2;
        counter <= 0;
    end

    else begin
        counter <= counter + 1'b1;
    end

end

endmodule

