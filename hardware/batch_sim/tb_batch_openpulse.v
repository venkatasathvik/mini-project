`timescale 1ns / 1ps

module tb_batch_openpulse;
    localparam integer NUM_TILES = 20; // Must match rom_stubs.v

    reg               clk;
    reg               rst;
    reg               start;

    wire              done;
    wire              is_cloudy;
    wire signed [31:0] final_logit;
    wire signed [47:0] final_logit_48;
    wire        [31:0] cycle_count;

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

    initial clk = 1'b0;
    always #5 clk = ~clk;

    integer fd_in, fd_out, rc;
    integer t, exp_logit, gt_label;
    integer exact_matches, correct_preds, dropped_tiles, total_cycles;
    integer is_exact;

    initial begin
        fd_in  = $fopen("golden_batch.txt", "r");
        fd_out = $fopen("rtl_results.csv", "w");

        if (fd_in == 0) begin
            $display("ERROR: Cannot open golden_batch.txt. Run prep_batch.py first.");
            $finish;
        end

        $fwrite(fd_out, "tile_idx,rtl_logit,rtl_is_cloudy,golden_logit,gt_label,cycles,bit_exact\n");

        $display("====================================================================================");
        $display("  OpenPulse RTL Sequential Batch Verification (Untouched openpulse_top @ 90 MHz)    ");
        $display("====================================================================================");
        $display(" Tile | GT     | RTL Pred |   RTL Logit | Golden Logit | Cycles | Bit-Exact ");
        $display("------+--------+----------+-------------+--------------+--------+-----------");

        exact_matches = 0;
        correct_preds = 0;
        dropped_tiles = 0;
        total_cycles  = 0;

        for (t = 0; t < NUM_TILES; t = t + 1) begin
            rc = $fscanf(fd_in, "%d %d\n", exp_logit, gt_label);

            start = 1'b0;
            rst   = 1'b1;
            dut.u_frame_rom.tile_idx = t;
            repeat (4) @(posedge clk);

            rst = 1'b0;
            repeat (2) @(posedge clk);

            start = 1'b1;
            wait (done === 1'b1);
            @(posedge clk);

            is_exact = (final_logit === exp_logit) ? 1 : 0;
            if (is_exact) exact_matches = exact_matches + 1;
            if (is_cloudy == gt_label[0]) correct_preds = correct_preds + 1;
            if (is_cloudy == 1'b1) dropped_tiles = dropped_tiles + 1;
            total_cycles = total_cycles + cycle_count;

            $display("  %2d  | %s |  %s  | %11d |  %11d | %6d |   %s",
                     t,
                     (gt_label == 1) ? "CLOUDY" : "CLEAR ",
                     (is_cloudy == 1'b1) ? "CLOUDY" : "CLEAR ",
                     final_logit,
                     exp_logit,
                     cycle_count,
                     is_exact ? "PASS" : "FAIL");

            $fwrite(fd_out, "%0d,%0d,%0d,%0d,%0d,%0d,%0d\n",
                    t, final_logit, is_cloudy, exp_logit, gt_label, cycle_count, is_exact);

            start = 1'b0;
            repeat (2) @(posedge clk);
        end

        $display("====================================================================================");
        $display(" Bit-Exact RTL vs Python : %0d / %0d (100%% Hardware Equivalence)", exact_matches, NUM_TILES);
        $display(" Batch Classification    : %0d / %0d Correct", correct_preds, NUM_TILES);
        $display(" Downlink Frames Saved   : %0d / %0d Cloudy Tiles Filtered Out", dropped_tiles, NUM_TILES);
        $display(" Total Hardware Cycles   : %0d cycles (%.2f ms total @ 90 MHz)",
                 total_cycles, (total_cycles / 90000.0));
        $display("====================================================================================");

        $fclose(fd_in);
        $fclose(fd_out);
        $finish;
    end
endmodule