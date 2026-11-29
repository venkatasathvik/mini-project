`timescale 1ns / 1ps

module vpg_top #(
    parameter FRAME_SIZE = 16384  // 128 x 128
)(
    input  wire        clk,
    input  wire        rst,
    input  wire        pclk_en,     // 1-cycle strobe from FSM to fetch next pixel

    output reg         vsync,       // Pulses high on last pixel of frame
    output reg  [13:0] pixel_addr,  // Drives frame_img_rom addra

    input  wire [7:0]  pixel_data,  // From frame_img_rom douta (1-cycle latency)
    output wire [7:0]  pixel_out,
    output reg         pixel_valid, // Aligned 1 cycle after pclk_en
    output reg  [6:0]  row_out,     // 0..127 aligned with pixel_out
    output reg  [6:0]  col_out      // 0..127 aligned with pixel_out
);

    assign pixel_out = pixel_data;

    always @(posedge clk) begin
        if (rst) begin
            pixel_addr  <= 14'd0;
            pixel_valid <= 1'b0;
            row_out     <= 7'd0;
            col_out     <= 7'd0;
            vsync       <= 1'b0;
        end else begin
            if (pclk_en) begin
                pixel_valid <= 1'b1;
                row_out     <= pixel_addr[13:7];
                col_out     <= pixel_addr[6:0];

                if (pixel_addr == FRAME_SIZE - 1) begin
                    pixel_addr <= 14'd0;
                    vsync      <= 1'b1;
                end else begin
                    pixel_addr <= pixel_addr + 14'd1;
                    vsync      <= 1'b0;
                end
            end else begin
                pixel_valid <= 1'b0;
                vsync       <= 1'b0;
            end
        end
    end

endmodule