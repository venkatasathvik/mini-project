`timescale 1ns / 1ps

module tb_openpulse_top;
    reg clk = 1'b0;
    reg rst = 1'b1;
    reg start = 1'b0;
    reg [7:0] all_tiles [0:(20*16384)-1];
    wire               done;
    wire               is_cloudy;
    wire signed [31:0] final_logit;
    wire signed [47:0] final_logit_48;
    wire        [31:0] cycle_count;

    // 100 MHz clock (10 ns period)
    always #5 clk = ~clk;

    openpulse_top dut (
        .clk            (clk),
        .rst            (rst),
        .start          (start),
        .done           (done),
        .is_cloudy      (is_cloudy),
        .final_logit    (final_logit),
        .final_logit_48 (final_logit_48),
        .cycle_count    (cycle_count)
    );

    initial begin
        // Hold reset cleanly for 5 clocks
        repeat (5) @(posedge clk);
        rst <= 1'b0;
        repeat (2) @(posedge clk);

        // Trigger full 128x128 CNN inference
        start <= 1'b1;

        // Wait for hardware completion
        @(posedge done);
        #1;

        $display("=========================================================");
        $display("OpenPulse Hardware Inference Complete!");
        $display("Total Clock Cycles : %0d", cycle_count);
        $display("Latency @ 100 MHz  : %0.4f ms", (cycle_count * 10.0) / 1000000.0);
        $display("Latency @ 200 MHz  : %0.4f ms", (cycle_count * 5.0)  / 1000000.0);
        $display("Final Logit (Dec)  : %0d", final_logit);
        $display("Final Logit (Hex)  : 0x%08X", final_logit);
        $display("Classification     : %s (%0d)", is_cloudy ? "CLOUDY" : "CLEAR", is_cloudy);
        $display("---------------------------------------------------------");
        if (final_logit === -32'sd1798483 && is_cloudy === 1'b0)
            $display("VERDICT: BIT-EXACT MATCH WITH GOLDEN CLEAR (-1798483 / 0xFFE48EAD)!");
        else if (final_logit === 32'sd503389 && is_cloudy === 1'b1)
            $display("VERDICT: BIT-EXACT MATCH WITH GOLDEN CLOUDY (503389 / 0x0007AE5D)!");
        else
            $display("VERDICT: CHECK LOGIT AGAINST PYTHON GOLDEN MODEL.");
        $display("=========================================================");

        repeat (5) @(posedge clk);
        $finish;
    end
endmodule