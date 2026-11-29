`timescale 1ns / 1ps

module openpulse_top (
    input  wire               clk,
    input  wire               rst,
    input  wire               start,

    output reg                done,
    output wire               is_cloudy,
    output wire signed [31:0] final_logit,
    output wire signed [47:0] final_logit_48,
    output reg         [31:0] cycle_count
);

    // =========================================================================
    // FSM States
    // =========================================================================
    localparam [2:0] S_IDLE       = 3'd0;
    localparam [2:0] S_LOAD_W     = 3'd1;
    localparam [2:0] S_PRELOAD_R0 = 3'd2;
    localparam [2:0] S_RUN_PASS   = 3'd3;
    localparam [2:0] S_WAIT_FC    = 3'd4;
    localparam [2:0] S_DONE       = 3'd5;

    reg [2:0] state;

    // =========================================================================
    // 1. BRAM ROM Instances (1-cycle read latency, Always Enabled)
    // =========================================================================
    reg  [5:0]  conv_w_addr;
    wire [7:0]  conv_w_dout;

    wire [13:0] frame_addr;
    wire [7:0]  frame_dout;

    reg         fc_busy;
    reg  [5:0]  fc_py;
    reg  [7:0]  fc_idx;
    wire [13:0] fc_rom_addr = {fc_idx[7:6], fc_py, fc_idx[5:0]};
    wire [7:0]  fc_rom_dout;

    conv1_weights_rom u_conv1_rom (
        .clka  (clk),
        .addra (conv_w_addr),
        .douta (conv_w_dout)
    );

    frame_img_rom u_frame_rom (
        .clka  (clk),
        .addra (frame_addr),
        .douta (frame_dout)
    );

    fc_weights_rom u_fc_rom (
        .clka  (clk),
        .addra (fc_rom_addr),
        .douta (fc_rom_dout)
    );

    // =========================================================================
    // 2. VPG Frame Streamer (128x128 = 16,384 pixels)
    // =========================================================================
    reg  [7:0] preload_cnt;
    reg  [6:0] row_y;
    reg  [1:0] pass_sel;
    reg  [7:0] cyc_cnt;

    wire pclk_en = ((state == S_PRELOAD_R0) && (preload_cnt < 8'd128)) ||
                   ((state == S_RUN_PASS) && (pass_sel == 2'd0) && (row_y < 7'd127) && (cyc_cnt < 8'd128));

    wire       vpg_vsync;
    wire [7:0] vpg_pixel_out;
    wire       vpg_pixel_valid;
    wire [6:0] vpg_row_out;
    wire [6:0] vpg_col_out;

    vpg_top #(
        .FRAME_SIZE(16384)
    ) u_vpg (
        .clk         (clk),
        .rst         (rst),
        .pclk_en     (pclk_en),
        .vsync       (vpg_vsync),
        .pixel_addr  (frame_addr),
        .pixel_data  (frame_dout),
        .pixel_out   (vpg_pixel_out),
        .pixel_valid (vpg_pixel_valid),
        .row_out     (vpg_row_out),
        .col_out     (vpg_col_out)
    );

    // =========================================================================
    // 3. On-Chip Conv1 Weight Registers (4 filters x 9 taps)
    // =========================================================================
    reg signed [7:0] conv_w0 [0:8];
    reg signed [7:0] conv_w1 [0:8];
    reg signed [7:0] conv_w2 [0:8];
    reg signed [7:0] conv_w3 [0:8];

    reg       w_valid;
    reg [1:0] w_f_cnt;
    reg [3:0] w_k_cnt;

    // Stationary 4x4 weight selection for current pass_sel
    reg [127:0] weights_flat;
    always @(*) begin
        weights_flat = 128'd0;
        case (pass_sel)
            2'd0: begin
                // Row 0 = tap 0, Row 1 = tap 1, Row 2 = tap 2, Row 3 = tap 3
                weights_flat[  7:  0] = conv_w0[0]; weights_flat[ 15:  8] = conv_w1[0];
                weights_flat[ 23: 16] = conv_w2[0]; weights_flat[ 31: 24] = conv_w3[0];
                weights_flat[ 39: 32] = conv_w0[1]; weights_flat[ 47: 40] = conv_w1[1];
                weights_flat[ 55: 48] = conv_w2[1]; weights_flat[ 63: 56] = conv_w3[1];
                weights_flat[ 71: 64] = conv_w0[2]; weights_flat[ 79: 72] = conv_w1[2];
                weights_flat[ 87: 80] = conv_w2[2]; weights_flat[ 95: 88] = conv_w3[2];
                weights_flat[103: 96] = conv_w0[3]; weights_flat[111:104] = conv_w1[3];
                weights_flat[119:112] = conv_w2[3]; weights_flat[127:120] = conv_w3[3];
            end
            2'd1: begin
                // Row 0 = tap 4, Row 1 = tap 5, Row 2 = tap 6, Row 3 = tap 7
                weights_flat[  7:  0] = conv_w0[4]; weights_flat[ 15:  8] = conv_w1[4];
                weights_flat[ 23: 16] = conv_w2[4]; weights_flat[ 31: 24] = conv_w3[4];
                weights_flat[ 39: 32] = conv_w0[5]; weights_flat[ 47: 40] = conv_w1[5];
                weights_flat[ 55: 48] = conv_w2[5]; weights_flat[ 63: 56] = conv_w3[5];
                weights_flat[ 71: 64] = conv_w0[6]; weights_flat[ 79: 72] = conv_w1[6];
                weights_flat[ 87: 80] = conv_w2[6]; weights_flat[ 95: 88] = conv_w3[6];
                weights_flat[103: 96] = conv_w0[7]; weights_flat[111:104] = conv_w1[7];
                weights_flat[119:112] = conv_w2[7]; weights_flat[127:120] = conv_w3[7];
            end
            default: begin
                // Pass 2: Row 0 = tap 8, Rows 1..3 = 0
                weights_flat[  7:  0] = conv_w0[8]; weights_flat[ 15:  8] = conv_w1[8];
                weights_flat[ 23: 16] = conv_w2[8]; weights_flat[ 31: 24] = conv_w3[8];
            end
        endcase
    end

    // =========================================================================
    // 4. Rotating 3-Row Line Buffers (3 x 128 x 8-bit)
    // =========================================================================
    reg signed [7:0] row_buf0 [0:127];
    reg signed [7:0] row_buf1 [0:127];
    reg signed [7:0] row_buf2 [0:127];

    reg [1:0] bank_prev, bank_curr, bank_next;

    wire [1:0] wr_bank = (state == S_PRELOAD_R0) ? bank_curr : bank_next;

    always @(posedge clk) begin
        if (vpg_pixel_valid) begin
            case (wr_bank)
                2'd0:    row_buf0[vpg_col_out] <= $signed(vpg_pixel_out);
                2'd1:    row_buf1[vpg_col_out] <= $signed(vpg_pixel_out);
                default: row_buf2[vpg_col_out] <= $signed(vpg_pixel_out);
            endcase
        end
    end

    // Extract 3x3 sliding window with zero padding at borders (padding = 1)
    wire [6:0] x_pos = cyc_cnt[6:0];
    wire [6:0] x_m1  = x_pos - 7'd1;
    wire [6:0] x_p1  = x_pos + 7'd1;

    reg signed [7:0] rp_l, rp_c, rp_r;
    reg signed [7:0] rc_l, rc_c, rc_r;
    reg signed [7:0] rn_l, rn_c, rn_r;

    always @(*) begin
        // Previous row (zero-padded when row_y == 0)
        if (row_y == 7'd0) begin
            rp_l = 8'sd0; rp_c = 8'sd0; rp_r = 8'sd0;
        end else begin
            case (bank_prev)
                2'd0: begin
                    rp_l = (x_pos == 7'd0)   ? 8'sd0 : row_buf0[x_m1];
                    rp_c = row_buf0[x_pos];
                    rp_r = (x_pos == 7'd127) ? 8'sd0 : row_buf0[x_p1];
                end
                2'd1: begin
                    rp_l = (x_pos == 7'd0)   ? 8'sd0 : row_buf1[x_m1];
                    rp_c = row_buf1[x_pos];
                    rp_r = (x_pos == 7'd127) ? 8'sd0 : row_buf1[x_p1];
                end
                default: begin
                    rp_l = (x_pos == 7'd0)   ? 8'sd0 : row_buf2[x_m1];
                    rp_c = row_buf2[x_pos];
                    rp_r = (x_pos == 7'd127) ? 8'sd0 : row_buf2[x_p1];
                end
            endcase
        end

        // Current row
        case (bank_curr)
            2'd0: begin
                rc_l = (x_pos == 7'd0)   ? 8'sd0 : row_buf0[x_m1];
                rc_c = row_buf0[x_pos];
                rc_r = (x_pos == 7'd127) ? 8'sd0 : row_buf0[x_p1];
            end
            2'd1: begin
                rc_l = (x_pos == 7'd0)   ? 8'sd0 : row_buf1[x_m1];
                rc_c = row_buf1[x_pos];
                rc_r = (x_pos == 7'd127) ? 8'sd0 : row_buf1[x_p1];
            end
            default: begin
                rc_l = (x_pos == 7'd0)   ? 8'sd0 : row_buf2[x_m1];
                rc_c = row_buf2[x_pos];
                rc_r = (x_pos == 7'd127) ? 8'sd0 : row_buf2[x_p1];
            end
        endcase

        // Next row (zero-padded when row_y == 127)
        if (row_y == 7'd127) begin
            rn_l = 8'sd0; rn_c = 8'sd0; rn_r = 8'sd0;
        end else begin
            case (bank_next)
                2'd0: begin
                    rn_l = (x_pos == 7'd0)   ? 8'sd0 : row_buf0[x_m1];
                    rn_c = row_buf0[x_pos];
                    rn_r = (x_pos == 7'd127) ? 8'sd0 : row_buf0[x_p1];
                end
                2'd1: begin
                    rn_l = (x_pos == 7'd0)   ? 8'sd0 : row_buf1[x_m1];
                    rn_c = row_buf1[x_pos];
                    rn_r = (x_pos == 7'd127) ? 8'sd0 : row_buf1[x_p1];
                end
                default: begin
                    rn_l = (x_pos == 7'd0)   ? 8'sd0 : row_buf2[x_m1];
                    rn_c = row_buf2[x_pos];
                    rn_r = (x_pos == 7'd127) ? 8'sd0 : row_buf2[x_p1];
                end
            endcase
        end
    end

    wire sa_valid_in = (state == S_RUN_PASS) && (cyc_cnt < 8'd128);
    reg signed [7:0] sa_act_r0, sa_act_r1, sa_act_r2, sa_act_r3;

    always @(*) begin
        if (sa_valid_in) begin
            case (pass_sel)
                2'd0: begin
                    sa_act_r0 = rp_l; sa_act_r1 = rp_c; sa_act_r2 = rp_r; sa_act_r3 = rc_l;
                end
                2'd1: begin
                    sa_act_r0 = rc_c; sa_act_r1 = rc_r; sa_act_r2 = rn_l; sa_act_r3 = rn_c;
                end
                default: begin
                    sa_act_r0 = rn_r; sa_act_r1 = 8'sd0; sa_act_r2 = 8'sd0; sa_act_r3 = 8'sd0;
                end
            endcase
        end else begin
            sa_act_r0 = 8'sd0; sa_act_r1 = 8'sd0; sa_act_r2 = 8'sd0; sa_act_r3 = 8'sd0;
        end
    end

    // =========================================================================
    // 5. 4x4 Weight-Stationary Systolic Array (16x mac_pe.v)
    // =========================================================================
    wire signed [31:0] sa_psum_c0, sa_psum_c1, sa_psum_c2, sa_psum_c3;
    wire               sa_valid_out;

    systolic_array_4x4 #(
        .DATA_WIDTH(8),
        .PSUM_WIDTH(32)
    ) u_systolic_array (
        .clk          (clk),
        .reset        (rst),
        .enable       (1'b1),
        .valid_in     (sa_valid_in),
        .act_in_r0    (sa_act_r0),
        .act_in_r1    (sa_act_r1),
        .act_in_r2    (sa_act_r2),
        .act_in_r3    (sa_act_r3),
        .weights_flat (weights_flat),
        .psum_out_c0  (sa_psum_c0),
        .psum_out_c1  (sa_psum_c1),
        .psum_out_c2  (sa_psum_c2),
        .psum_out_c3  (sa_psum_c3),
        .valid_out    (sa_valid_out)
    );

    // =========================================================================
    // 6. Row Partial Sums + ReLU + On-the-Fly 2x2 Max-Pooling
    // =========================================================================
    reg signed [19:0] row_psum0 [0:127];
    reg signed [19:0] row_psum1 [0:127];
    reg signed [19:0] row_psum2 [0:127];
    reg signed [19:0] row_psum3 [0:127];

    reg signed [19:0] even_pool0 [0:63];
    reg signed [19:0] even_pool1 [0:63];
    reg signed [19:0] even_pool2 [0:63];
    reg signed [19:0] even_pool3 [0:63];

    reg signed [19:0] fc_buf0 [0:63];
    reg signed [19:0] fc_buf1 [0:63];
    reg signed [19:0] fc_buf2 [0:63];
    reg signed [19:0] fc_buf3 [0:63];

    reg [6:0] out_x;
    wire [5:0] out_px = out_x[6:1];

    wire signed [19:0] sum_f0 = row_psum0[out_x] + $signed(sa_psum_c0[19:0]);
    wire signed [19:0] sum_f1 = row_psum1[out_x] + $signed(sa_psum_c1[19:0]);
    wire signed [19:0] sum_f2 = row_psum2[out_x] + $signed(sa_psum_c2[19:0]);
    wire signed [19:0] sum_f3 = row_psum3[out_x] + $signed(sa_psum_c3[19:0]);

    // ReLU via sign-bit MUX
    wire signed [19:0] relu_f0 = sum_f0[19] ? 20'sd0 : sum_f0;
    wire signed [19:0] relu_f1 = sum_f1[19] ? 20'sd0 : sum_f1;
    wire signed [19:0] relu_f2 = sum_f2[19] ? 20'sd0 : sum_f2;
    wire signed [19:0] relu_f3 = sum_f3[19] ? 20'sd0 : sum_f3;

    // 2x2 Max-Pool comparators
    wire signed [19:0] max_f0 = (relu_f0 > even_pool0[out_px]) ? relu_f0 : even_pool0[out_px];
    wire signed [19:0] max_f1 = (relu_f1 > even_pool1[out_px]) ? relu_f1 : even_pool1[out_px];
    wire signed [19:0] max_f2 = (relu_f2 > even_pool2[out_px]) ? relu_f2 : even_pool2[out_px];
    wire signed [19:0] max_f3 = (relu_f3 > even_pool3[out_px]) ? relu_f3 : even_pool3[out_px];

    always @(posedge clk) begin
        if (sa_valid_out) begin
            if (pass_sel == 2'd0) begin
                row_psum0[out_x] <= $signed(sa_psum_c0[19:0]);
                row_psum1[out_x] <= $signed(sa_psum_c1[19:0]);
                row_psum2[out_x] <= $signed(sa_psum_c2[19:0]);
                row_psum3[out_x] <= $signed(sa_psum_c3[19:0]);
            end else if (pass_sel == 2'd1) begin
                row_psum0[out_x] <= sum_f0;
                row_psum1[out_x] <= sum_f1;
                row_psum2[out_x] <= sum_f2;
                row_psum3[out_x] <= sum_f3;
            end else begin
                // Pass 2: ReLU + 2x2 MaxPool
                if (!row_y[0]) begin
                    // Even row
                    if (!out_x[0]) begin
                        even_pool0[out_px] <= relu_f0;
                        even_pool1[out_px] <= relu_f1;
                        even_pool2[out_px] <= relu_f2;
                        even_pool3[out_px] <= relu_f3;
                    end else begin
                        even_pool0[out_px] <= max_f0;
                        even_pool1[out_px] <= max_f1;
                        even_pool2[out_px] <= max_f2;
                        even_pool3[out_px] <= max_f3;
                    end
                end else begin
                    // Odd row
                    if (!out_x[0]) begin
                        even_pool0[out_px] <= max_f0;
                        even_pool1[out_px] <= max_f1;
                        even_pool2[out_px] <= max_f2;
                        even_pool3[out_px] <= max_f3;
                    end else begin
                        fc_buf0[out_px] <= max_f0;
                        fc_buf1[out_px] <= max_f1;
                        fc_buf2[out_px] <= max_f2;
                        fc_buf3[out_px] <= max_f3;
                    end
                end
            end
        end
    end

    // =========================================================================
    // 7. Concurrent Dedicated FC DSP48E1 MAC (20-bit x 8-bit -> 48-bit Acc)
    // =========================================================================
    reg                fc_pipe_valid;
    reg signed [19:0]  fc_pipe_act;
    reg signed [47:0]  fc_acc;

    reg signed [19:0]  fc_buf_mux;
    always @(*) begin
        case (fc_idx[7:6])
            2'd0:    fc_buf_mux = fc_buf0[fc_idx[5:0]];
            2'd1:    fc_buf_mux = fc_buf1[fc_idx[5:0]];
            2'd2:    fc_buf_mux = fc_buf2[fc_idx[5:0]];
            default: fc_buf_mux = fc_buf3[fc_idx[5:0]];
        endcase
    end

    wire signed [7:0]  fc_w_signed = $signed(fc_rom_dout);
    wire signed [27:0] fc_prod     = fc_pipe_act * fc_w_signed;

    assign final_logit_48 = fc_acc;
    assign final_logit    = fc_acc[31:0];
    assign is_cloudy      = (!fc_acc[47]) && (fc_acc != 48'sd0);

    // =========================================================================
    // 8. Master Control FSM & Cycle Counter
    // =========================================================================
    always @(posedge clk) begin
        if (rst) begin
            state         <= S_IDLE;
            done          <= 1'b0;
            cycle_count   <= 32'd0;
            conv_w_addr   <= 6'd0;
            w_valid       <= 1'b0;
            w_f_cnt       <= 2'd0;
            w_k_cnt       <= 4'd0;
            preload_cnt   <= 8'd0;
            row_y         <= 7'd0;
            pass_sel      <= 2'd0;
            cyc_cnt       <= 8'd0;
            out_x         <= 7'd0;
            bank_prev     <= 2'd0;
            bank_curr     <= 2'd1;
            bank_next     <= 2'd2;
            fc_busy       <= 1'b0;
            fc_py         <= 6'd0;
            fc_idx        <= 8'd0;
            fc_pipe_valid <= 1'b0;
            fc_pipe_act   <= 20'sd0;
            fc_acc        <= 48'sd0;
        end else begin
            // Track active inference cycles
            if (state != S_IDLE && state != S_DONE)
                cycle_count <= cycle_count + 32'd1;

            // Track systolic array output column index
            if (sa_valid_out)
                out_x <= (out_x == 7'd127) ? 7'd0 : (out_x + 7'd1);

            // Concurrent FC MAC pipeline
            if (fc_pipe_valid)
                fc_acc <= fc_acc + {{20{fc_prod[27]}}, fc_prod};

            if (fc_busy) begin
                fc_pipe_valid <= 1'b1;
                fc_pipe_act   <= fc_buf_mux;
                if (fc_idx == 8'd255) begin
                    fc_busy <= 1'b0;
                    fc_idx  <= 8'd0;
                end else begin
                    fc_idx  <= fc_idx + 8'd1;
                end
            end else begin
                fc_pipe_valid <= 1'b0;
                fc_pipe_act   <= 20'sd0;
            end

            // Main FSM transitions
            case (state)
                S_IDLE: begin
                    done <= 1'b0;
                    if (start) begin
                        state       <= S_LOAD_W;
                        cycle_count <= 32'd0;
                        conv_w_addr <= 6'd0;
                        w_valid     <= 1'b0;
                        w_f_cnt     <= 2'd0;
                        w_k_cnt     <= 4'd0;
                        fc_acc      <= 48'sd0;
                        bank_prev   <= 2'd0;
                        bank_curr   <= 2'd1;
                        bank_next   <= 2'd2;
                    end
                end

                S_LOAD_W: begin
                    if (w_valid) begin
                        case (w_f_cnt)
                            2'd0:    conv_w0[w_k_cnt] <= $signed(conv_w_dout);
                            2'd1:    conv_w1[w_k_cnt] <= $signed(conv_w_dout);
                            2'd2:    conv_w2[w_k_cnt] <= $signed(conv_w_dout);
                            default: conv_w3[w_k_cnt] <= $signed(conv_w_dout);
                        endcase

                        if (w_f_cnt == 2'd3 && w_k_cnt == 4'd8) begin
                            state       <= S_PRELOAD_R0;
                            w_valid     <= 1'b0;
                            preload_cnt <= 8'd0;
                        end else if (w_k_cnt == 4'd8) begin
                            w_k_cnt <= 4'd0;
                            w_f_cnt <= w_f_cnt + 2'd1;
                        end else begin
                            w_k_cnt <= w_k_cnt + 4'd1;
                        end
                    end

                    if (!(w_valid && w_f_cnt == 2'd3 && w_k_cnt == 4'd8)) begin
                        w_valid <= 1'b1;
                        if (conv_w_addr < 6'd35)
                            conv_w_addr <= conv_w_addr + 6'd1;
                    end
                end

                S_PRELOAD_R0: begin
                    if (preload_cnt == 8'd128) begin
                        state    <= S_RUN_PASS;
                        row_y    <= 7'd0;
                        pass_sel <= 2'd0;
                        cyc_cnt  <= 8'd0;
                        out_x    <= 7'd0;
                    end else begin
                        preload_cnt <= preload_cnt + 8'd1;
                    end
                end

                S_RUN_PASS: begin
                    if (cyc_cnt == 8'd134) begin
                        cyc_cnt <= 8'd0;
                        out_x   <= 7'd0;
                        if (pass_sel < 2'd2) begin
                            pass_sel <= pass_sel + 2'd1;
                        end else begin
                            pass_sel <= 2'd0;
                            if (row_y[0]) begin
                                fc_busy <= 1'b1;
                                fc_py   <= row_y[6:1];
                                fc_idx  <= 8'd0;
                            end
                            if (row_y == 7'd127) begin
                                state <= S_WAIT_FC;
                            end else begin
                                row_y     <= row_y + 7'd1;
                                bank_prev <= bank_curr;
                                bank_curr <= bank_next;
                                bank_next <= bank_prev;
                            end
                        end
                    end else begin
                        cyc_cnt <= cyc_cnt + 8'd1;
                    end
                end

                S_WAIT_FC: begin
                    if (!fc_busy && !fc_pipe_valid) begin
                        state <= S_DONE;
                        done  <= 1'b1;
                    end
                end

                S_DONE: begin
                    done <= 1'b1;
                    if (!start)
                        state <= S_IDLE;
                end

                default: state <= S_IDLE;
            endcase
        end
    end

endmodule