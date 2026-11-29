`timescale 1ns / 1ps

module tb_systolic_array_4x4;
    reg clk = 0;
    reg reset = 1;
    reg enable = 0;
    reg valid_in = 0;

    reg signed [7:0] act_in_r0, act_in_r1, act_in_r2, act_in_r3;
    reg [127:0] weights_flat;

    wire signed [31:0] psum_out_c0, psum_out_c1, psum_out_c2, psum_out_c3;
    wire valid_out;

    always #5 clk = ~clk; // 100 MHz

    systolic_array_4x4 dut (
        .clk(clk), .reset(reset), .enable(enable), .valid_in(valid_in),
        .act_in_r0(act_in_r0), .act_in_r1(act_in_r1),
        .act_in_r2(act_in_r2), .act_in_r3(act_in_r3),
        .weights_flat(weights_flat),
        .psum_out_c0(psum_out_c0), .psum_out_c1(psum_out_c1),
        .psum_out_c2(psum_out_c2), .psum_out_c3(psum_out_c3),
        .valid_out(valid_out)
    );

    // Helper task to pack weight at (row r, col c)
    task set_w(input integer r, input integer c, input signed [7:0] val);
        begin
            weights_flat[((r*4 + c)*8) +: 8] = val;
        end
    endtask

    initial begin
        act_in_r0 = 0; act_in_r1 = 0; act_in_r2 = 0; act_in_r3 = 0;
        weights_flat = 128'd0;

        // Col 0: [1, 2, 3, 4] | Col 1: [-1, 2, -3, 4] | Col 2: [10, 0, -10, 5] | Col 3: [2, 2, 2, 2]
        set_w(0,0, 8'sd1);  set_w(1,0, 8'sd2);  set_w(2,0, 8'sd3);   set_w(3,0, 8'sd4);
        set_w(0,1,-8'sd1);  set_w(1,1, 8'sd2);  set_w(2,1,-8'sd3);   set_w(3,1, 8'sd4);
        set_w(0,2, 8'sd10); set_w(1,2, 8'sd0);  set_w(2,2,-8'sd10);  set_w(3,2, 8'sd5);
        set_w(0,3, 8'sd2);  set_w(1,3, 8'sd2);  set_w(2,3, 8'sd2);   set_w(3,3, 8'sd2);

        repeat (3) @(posedge clk);
        reset  <= 0;
        enable <= 1;

        // Inject 1 vector: [10, 20, 30, 40]
        @(posedge clk);
        valid_in  <= 1;
        act_in_r0 <= 8'sd10;
        act_in_r1 <= 8'sd20;
        act_in_r2 <= 8'sd30;
        act_in_r3 <= 8'sd40;

        @(posedge clk);
        valid_in  <= 0;
        act_in_r0 <= 0; act_in_r1 <= 0; act_in_r2 <= 0; act_in_r3 <= 0;

        // Wait for valid_out
        @(posedge valid_out);
        #1;
        $display("Outputs: c0=%0d (exp 300), c1=%0d (exp 100), c2=%0d (exp 0), c3=%0d (exp 200)",
                 psum_out_c0, psum_out_c1, psum_out_c2, psum_out_c3);

        if (psum_out_c0 == 300 && psum_out_c1 == 100 && psum_out_c2 == 0 && psum_out_c3 == 200)
            $display("PASS: 4x4 Systolic Array bit-exact and aligned!");
        else
            $display("FAIL: Check skew/deskew alignment.");

        repeat (5) @(posedge clk);
        $finish;
    end
endmodule