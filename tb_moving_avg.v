`timescale 1ns/1ps

module tb_moving_avg;
    reg         clk;
    reg         rst_n;
    reg         valid_in;
    reg  [15:0] data_in;
    wire        valid_out;
    wire [15:0] data_out;

    moving_avg_filter #(.WIDTH(16)) dut (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_in),
        .data_in(data_in),
        .valid_out(valid_out),
        .data_out(data_out)
    );

    // 100 MHz clock (10 ns period)
    initial clk = 0;
    always #5 clk = ~clk;

    integer i;
    reg [15:0] sensor_samples [0:11];

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_moving_avg);

        // Simulated noisy PPG / accelerometer trace (spike at index 5)
        sensor_samples[0]  = 16'd100;
        sensor_samples[1]  = 16'd102;
        sensor_samples[2]  = 16'd98;
        sensor_samples[3]  = 16'd101;
        sensor_samples[4]  = 16'd100;
        sensor_samples[5]  = 16'd400; // sudden motion noise spike
        sensor_samples[6]  = 16'd102;
        sensor_samples[7]  = 16'd99;
        sensor_samples[8]  = 16'd101;
        sensor_samples[9]  = 16'd100;
        sensor_samples[10] = 16'd100;
        sensor_samples[11] = 16'd100;

        rst_n = 0; valid_in = 0; data_in = 0;
        #20;
        rst_n = 1;

        for (i = 0; i < 12; i = i + 1) begin
            @(negedge clk);
            valid_in = 1;
            data_in  = sensor_samples[i];
            @(posedge clk);
            #1;
            $display("Cycle %2d | Raw Input: %3d | Filtered Output: %3d", i, data_in, data_out);
        end

        @(negedge clk);
        valid_in = 0;
        #20;
        $finish;
    end
endmodule
