module moving_avg_filter #(
    parameter WIDTH = 16
)(
    input  wire                 clk,
    input  wire                 rst_n,
    input  wire                 valid_in,
    input  wire [WIDTH-1:0]     data_in,
    output reg                  valid_out,
    output reg  [WIDTH-1:0]     data_out
);

    reg [WIDTH-1:0] s0, s1, s2, s3;
    wire [WIDTH+1:0] sum;

    // Bit-width WIDTH+2 prevents overflow when adding 4 samples
    assign sum = s0 + s1 + s2 + s3;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            s0        <= 0;
            s1        <= 0;
            s2        <= 0;
            s3        <= 0;
            data_out  <= 0;
            valid_out <= 1'b0;
        end else if (valid_in) begin
            // Shift new sample into the 4-tap delay line
            s3 <= s2;
            s2 <= s1;
            s1 <= s0;
            s0 <= data_in;

            // Divide by 4 using right-shift (slice bits [WIDTH+1:2])
            data_out  <= sum[WIDTH+1:2];
            valid_out <= 1'b1;
        end else begin
            valid_out <= 1'b0;
        end
    end

endmodule
