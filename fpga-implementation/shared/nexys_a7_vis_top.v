`timescale 1ns / 1ps

module nexys_a7_vis_top #(
    parameter integer CLK_HZ     = 90_000_000,
    parameter integer BAUD_RATE  = 115_200,
    parameter integer TILE_BYTES = 16384
)(
    input  wire       clk_100mhz,
    input  wire       cpu_resetn,   // Active-low push button (C12)
    input  wire       uart_rx,      // USB-UART TXD_IN from PC (C4)
    output wire       uart_tx,      // USB-UART RXD_OUT to PC (D4)
    output reg        led_status    // LED0 (H17): ON when tile TX completes
);

    localparam integer CLKS_PER_BIT = CLK_HZ / BAUD_RATE; // ~781 at 90 MHz / 115200

    // -------------------------------------------------------------------------
    // 1. 100 MHz -> 90 MHz Clocking Wizard + Active-Low Reset Inversion
    // -------------------------------------------------------------------------
    wire clk_90m;
    wire mmcm_locked;
    wire sys_rst;

    clk_wiz_0 u_clk_wiz (
        .clk_in1 (clk_100mhz),
        .clk_out1(clk_90m),
        .reset   (~cpu_resetn),
        .locked  (mmcm_locked)
    );

    assign sys_rst = (~cpu_resetn) | (~mmcm_locked);

    // -------------------------------------------------------------------------
    // 2. UART RX (115200 8N1) Byte Receiver & Frame Trigger
    //    Receives 16,384 bytes (128x128 tile), then pulses `core_start`
    // -------------------------------------------------------------------------
    wire       rx_byte_valid;
    wire [7:0] rx_byte_data;
    wire       tx_pkt_done;

    uart_rx_8n1 #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) u_uart_rx (
        .clk       (clk_90m),
        .rst       (sys_rst),
        .rx_pin    (uart_rx),
        .byte_valid(rx_byte_valid),
        .byte_data (rx_byte_data)
    );

    reg [13:0] rx_byte_cnt;
    reg        core_start;
    reg        busy;

    wire        core_done;
    wire        core_is_cloudy;
    wire signed [31:0] core_final_logit;
    wire signed [47:0] core_final_logit_48;
    wire        [31:0] core_cycle_count;

    always @(posedge clk_90m) begin
        if (sys_rst) begin
            rx_byte_cnt <= 14'd0;
            core_start  <= 1'b0;
            busy        <= 1'b0;
            led_status  <= 1'b0;
        end else begin
            if (!busy && rx_byte_valid) begin
                if (rx_byte_cnt == TILE_BYTES - 1) begin
                    rx_byte_cnt <= 14'd0;
                    core_start  <= 1'b1;
                    busy        <= 1'b1;
                    led_status  <= 1'b0;
                end else begin
                    rx_byte_cnt <= rx_byte_cnt + 14'd1;
                end
            end

            // Release `start` once `done` asserts so `openpulse_top` returns to S_IDLE
            if (core_done) begin
                core_start <= 1'b0;
            end

            if (tx_pkt_done) begin
                busy       <= 1'b0;
                led_status <= 1'b1;
            end
        end
    end

    // -------------------------------------------------------------------------
    // 2b. 16 KB UART Frame Buffer (Inferred BRAM, 1-cycle read latency)
    // -------------------------------------------------------------------------
    (* ram_style = "block" *) reg [7:0] uart_frame_ram [0:TILE_BYTES-1];
    wire [13:0] core_frame_addr;
    reg  [7:0]  uart_frame_dout;

    always @(posedge clk_90m) begin
        if (!busy && rx_byte_valid) begin
            uart_frame_ram[rx_byte_cnt] <= rx_byte_data;
        end
        uart_frame_dout <= uart_frame_ram[core_frame_addr];
    end

    // -------------------------------------------------------------------------
    // 3. OpenPulse VIS Core Instantiation
    // -------------------------------------------------------------------------
    openpulse_top u_openpulse_top (
        .clk            (clk_90m),
        .rst            (sys_rst),
        .start          (core_start),
        .ext_frame_en   (1'b1),
        .ext_frame_data (uart_frame_dout),
        .frame_addr_out (core_frame_addr),
        .done           (core_done),
        .is_cloudy      (core_is_cloudy),
        .final_logit    (core_final_logit),
        .final_logit_48 (core_final_logit_48),
        .cycle_count    (core_cycle_count)
    );

    // -------------------------------------------------------------------------
    // 4. Latch Result on `core_done` & Stream 9 Bytes Back Over UART TX
    //    Packet: [is_cloudy, logit[31:24..0], cyc[31:24..0]]
    // -------------------------------------------------------------------------
    reg [7:0]   tx_buf [0:8];
    reg [3:0]   tx_idx;
    reg         tx_send;
    reg [7:0]   tx_byte;
    wire        tx_busy;
    reg         tx_pkt_done_r;
    reg         sending_pkt;
    reg         done_seen;

    assign tx_pkt_done = tx_pkt_done_r;

    always @(posedge clk_90m) begin
        if (sys_rst) begin
            sending_pkt   <= 1'b0;
            tx_send       <= 1'b0;
            tx_idx        <= 4'd0;
            tx_pkt_done_r <= 1'b0;
            done_seen     <= 1'b0;
        end else begin
            tx_send       <= 1'b0;
            tx_pkt_done_r <= 1'b0;

            if (!core_done)
                done_seen <= 1'b0;

            if (core_done && !done_seen && !sending_pkt) begin
                done_seen     <= 1'b1;
                tx_buf[0]     <= {7'd0, core_is_cloudy};
                tx_buf[1]     <= core_final_logit[31:24];
                tx_buf[2]     <= core_final_logit[23:16];
                tx_buf[3]     <= core_final_logit[15:8];
                tx_buf[4]     <= core_final_logit[7:0];
                tx_buf[5]     <= core_cycle_count[31:24];
                tx_buf[6]     <= core_cycle_count[23:16];
                tx_buf[7]     <= core_cycle_count[15:8];
                tx_buf[8]     <= core_cycle_count[7:0];
                tx_idx        <= 4'd0;
                sending_pkt   <= 1'b1;
            end else if (sending_pkt && !tx_busy && !tx_send) begin
                if (tx_idx < 4'd9) begin
                    tx_byte <= tx_buf[tx_idx];
                    tx_send <= 1'b1;
                    tx_idx  <= tx_idx + 4'd1;
                end else begin
                    sending_pkt   <= 1'b0;
                    tx_pkt_done_r <= 1'b1;
                end
            end
        end
    end

    uart_tx_8n1 #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) u_uart_tx (
        .clk      (clk_90m),
        .rst      (sys_rst),
        .tx_start (tx_send),
        .tx_data  (tx_byte),
        .tx_pin   (uart_tx),
        .tx_busy  (tx_busy)
    );

endmodule


module uart_rx_8n1 #(
    parameter integer CLKS_PER_BIT = 781
)(
    input  wire       clk,
    input  wire       rst,
    input  wire       rx_pin,
    output reg        byte_valid,
    output reg  [7:0] byte_data
);
    localparam [1:0] S_IDLE  = 2'd0,
                     S_START = 2'd1,
                     S_DATA  = 2'd2,
                     S_STOP  = 2'd3;

    reg [1:0]  state;
    reg [15:0] clk_cnt;
    reg [2:0]  bit_idx;
    reg [7:0]  shifter;
    reg        rx_d1, rx_d2;

    always @(posedge clk) begin
        if (rst) begin
            rx_d1 <= 1'b1;
            rx_d2 <= 1'b1;
        end else begin
            rx_d1 <= rx_pin;
            rx_d2 <= rx_d1;
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            state      <= S_IDLE;
            clk_cnt    <= 16'd0;
            bit_idx    <= 3'd0;
            shifter    <= 8'd0;
            byte_valid <= 1'b0;
            byte_data  <= 8'd0;
        end else begin
            byte_valid <= 1'b0;
            case (state)
                S_IDLE: begin
                    clk_cnt <= 16'd0;
                    bit_idx <= 3'd0;
                    if (rx_d2 == 1'b0)
                        state <= S_START;
                end
                S_START: begin
                    if (clk_cnt == (CLKS_PER_BIT / 2)) begin
                        if (rx_d2 == 1'b0) begin
                            clk_cnt <= 16'd0;
                            state   <= S_DATA;
                        end else begin
                            state <= S_IDLE;
                        end
                    end else begin
                        clk_cnt <= clk_cnt + 16'd1;
                    end
                end
                S_DATA: begin
                    if (clk_cnt == CLKS_PER_BIT - 1) begin
                        clk_cnt          <= 16'd0;
                        shifter[bit_idx] <= rx_d2;
                        if (bit_idx == 3'd7) begin
                            bit_idx <= 3'd0;
                            state   <= S_STOP;
                        end else begin
                            bit_idx <= bit_idx + 3'd1;
                        end
                    end else begin
                        clk_cnt <= clk_cnt + 16'd1;
                    end
                end
                S_STOP: begin
                    if (clk_cnt == CLKS_PER_BIT - 1) begin
                        clk_cnt    <= 16'd0;
                        byte_data  <= shifter;
                        byte_valid <= 1'b1;
                        state      <= S_IDLE;
                    end else begin
                        clk_cnt <= clk_cnt + 16'd1;
                    end
                end
            endcase
        end
    end
endmodule


module uart_tx_8n1 #(
    parameter integer CLKS_PER_BIT = 781
)(
    input  wire       clk,
    input  wire       rst,
    input  wire       tx_start,
    input  wire [7:0] tx_data,
    output reg        tx_pin,
    output reg        tx_busy
);
    localparam [1:0] S_IDLE  = 2'd0,
                     S_START = 2'd1,
                     S_DATA  = 2'd2,
                     S_STOP  = 2'd3;

    reg [1:0]  state;
    reg [15:0] clk_cnt;
    reg [2:0]  bit_idx;
    reg [7:0]  shifter;

    always @(posedge clk) begin
        if (rst) begin
            state   <= S_IDLE;
            clk_cnt <= 16'd0;
            bit_idx <= 3'd0;
            shifter <= 8'd0;
            tx_pin  <= 1'b1;
            tx_busy <= 1'b0;
        end else begin
            case (state)
                S_IDLE: begin
                    tx_pin  <= 1'b1;
                    tx_busy <= 1'b0;
                    clk_cnt <= 16'd0;
                    bit_idx <= 3'd0;
                    if (tx_start) begin
                        shifter <= tx_data;
                        tx_busy <= 1'b1;
                        state   <= S_START;
                    end
                end
                S_START: begin
                    tx_pin <= 1'b0;
                    if (clk_cnt == CLKS_PER_BIT - 1) begin
                        clk_cnt <= 16'd0;
                        state   <= S_DATA;
                    end else begin
                        clk_cnt <= clk_cnt + 16'd1;
                    end
                end
                S_DATA: begin
                    tx_pin <= shifter[bit_idx];
                    if (clk_cnt == CLKS_PER_BIT - 1) begin
                        clk_cnt <= 16'd0;
                        if (bit_idx == 3'd7) begin
                            bit_idx <= 3'd0;
                            state   <= S_STOP;
                        end else begin
                            bit_idx <= bit_idx + 3'd1;
                        end
                    end else begin
                        clk_cnt <= clk_cnt + 16'd1;
                    end
                end
                S_STOP: begin
                    tx_pin <= 1'b1;
                    if (clk_cnt == CLKS_PER_BIT - 1) begin
                        clk_cnt <= 16'd0;
                        tx_busy <= 1'b0;
                        state   <= S_IDLE;
                    end else begin
                        clk_cnt <= clk_cnt + 16'd1;
                    end
                end
            endcase
        end
    end
endmodule