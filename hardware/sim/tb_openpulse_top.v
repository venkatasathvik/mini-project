`timescale 1ns / 1ps
//`define SIM_FRAME_OVERRIDE

module tb_openpulse_top;
    reg clk   = 1'b0;
    reg rst   = 1'b1;
    reg start = 1'b0;

    localparam integer NUM_TILES  = 20;
    localparam integer TILE_BYTES = 16384;

    reg [7:0] all_tiles [0:(NUM_TILES*TILE_BYTES)-1];

    integer    current_tile          = 0;
    reg        sim_frame_override_en   = 1'b0;
    wire [7:0] sim_frame_override_data;

    wire               done;
    wire               is_cloudy;
    wire signed [31:0] final_logit;
    wire signed [47:0] final_logit_48;
    wire        [31:0] cycle_count;

    integer t;
    integer k;

    // 100 MHz clock (10 ns period)
    always #5 clk = ~clk;

    openpulse_top dut (
        .clk                     (clk),
        .rst                     (rst),
        .start                   (start),
`ifdef SIM_FRAME_OVERRIDE
        .sim_frame_override_en   (sim_frame_override_en),
        .sim_frame_override_data (sim_frame_override_data),
`endif
        .done                    (done),
        .is_cloudy               (is_cloudy),
        .final_logit             (final_logit),
        .final_logit_48          (final_logit_48),
        .cycle_count             (cycle_count)
    );

    // Supply the active tile's byte corresponding to dut.frame_addr
    assign sim_frame_override_data =
        all_tiles[(current_tile * TILE_BYTES) + dut.frame_addr];

    initial begin
        // Initialize array to X first so we can verify $readmemh loaded data
        for (k = 0; k < (NUM_TILES * TILE_BYTES); k = k + 1) begin
            all_tiles[k] = 8'hxx;
        end

        // Check current simulation folder first, then the shared folder path
        $readmemh("tiles_20x16384.hex", all_tiles);
        if (^all_tiles[0] === 1'bx) begin
            $readmemh("C:/Users/sathv/OneDrive/Desktop/project-work/mini-project/fpga-implementation/shared/tiles_20x16384.hex", all_tiles);
        end

        if (^all_tiles[0] === 1'bx) begin
            $display("ERROR: Failed to load tiles_20x16384.hex into all_tiles.");
            $display("Check that tiles_20x16384.hex is in your shared folder.");
            $finish;
        end

        // Hold reset cleanly for 5 clocks
        repeat (5) @(posedge clk);
        rst <= 1'b0;
        repeat (2) @(posedge clk);

        for (t = 0; t < NUM_TILES; t = t + 1) begin
            current_tile          = t;
            sim_frame_override_en = 1'b1;

            // Trigger 128x128 CNN inference for tile `t`
            @(posedge clk);
            start <= 1'b1;

            // Wait for hardware completion
            @(posedge done);
            #1;

            $display("Tile %0d | cycles=%0d | logit32=%0d (0x%08X) | logit48=%0d | cloudy=%0b (%s)",
                     t, cycle_count, final_logit, final_logit, final_logit_48,
                     is_cloudy, is_cloudy ? "CLOUDY" : "CLEAR");

            // Deassert `start` and wait until `done` drops so DUT returns to S_IDLE
            @(posedge clk);
            start <= 1'b0;
            @(negedge done);
            repeat (3) @(posedge clk);
        end

        sim_frame_override_en = 1'b0;
        repeat (5) @(posedge clk);
        $finish;
    end
endmodule