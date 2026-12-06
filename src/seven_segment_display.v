
module seven_segment_display (
    input wire clk,
    input wire [3:0] password,
    input wire [2:0] digit_count,
    output reg [6:0] SEG,
    output reg DP,
    output reg [7:0] AN
);

reg [19:0] refresh_counter = 0;

always @(posedge clk) begin
    refresh_counter <= refresh_counter + 1'b1;
end

always @(*) begin
    AN  = 8'b11111111;
    SEG = 7'b1111111;
    DP  = 1'b1;

    case (refresh_counter[19:18])

        // Rightmost digit
        2'b00: begin
            AN = 8'b11111110;
            if (digit_count >= 1)
                SEG = password[0] ? 7'b1111001 : 7'b1000000;
        end

        // Second digit
        2'b01: begin
            AN = 8'b11111101;
            if (digit_count >= 2)
                SEG = password[1] ? 7'b1111001 : 7'b1000000;
        end

        // Third digit
        2'b10: begin
            AN = 8'b11111011;
            if (digit_count >= 3)
                SEG = password[2] ? 7'b1111001 : 7'b1000000;
        end

        // Leftmost digit
        2'b11: begin
            AN = 8'b11110111;
            if (digit_count >= 4)
                SEG = password[3] ? 7'b1111001 : 7'b1000000;
        end

    endcase
end

endmodule
