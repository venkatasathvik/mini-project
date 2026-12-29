`timescale 1ns / 1ps

module systolic_array_4x4 #(
    parameter DATA_WIDTH = 8,
    parameter PSUM_WIDTH = 32
)(
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire valid_in,

    // Aligned 4-row activation inputs (one tap per row)
    input  wire signed [DATA_WIDTH-1:0] act_in_r0,
    input  wire signed [DATA_WIDTH-1:0] act_in_r1,
    input  wire signed [DATA_WIDTH-1:0] act_in_r2,
    input  wire signed [DATA_WIDTH-1:0] act_in_r3,

    // Packed 4x4 stationary weights: slot (r*4 + c) = PE(row r, col c)
    input  wire [16*DATA_WIDTH-1:0]     weights_flat,

    // Aligned 4-column partial sum outputs (Filter 0..3), latency = 7 cycles
    output wire signed [PSUM_WIDTH-1:0] psum_out_c0,
    output wire signed [PSUM_WIDTH-1:0] psum_out_c1,
    output wire signed [PSUM_WIDTH-1:0] psum_out_c2,
    output wire signed [PSUM_WIDTH-1:0] psum_out_c3,
    output wire                         valid_out
);

    // Unpack weights into 4x4 grid
    wire signed [DATA_WIDTH-1:0] w_mat [0:3][0:3];
    genvar gr, gc;
    generate
        for (gr = 0; gr < 4; gr = gr + 1) begin : UNPACK_R
            for (gc = 0; gc < 4; gc = gc + 1) begin : UNPACK_C
                assign w_mat[gr][gc] = weights_flat[((gr*4 + gc)*DATA_WIDTH) +: DATA_WIDTH];
            end
        end
    endgenerate

    // Input skew registers: row r delayed by r cycles
    reg signed [DATA_WIDTH-1:0] skew_r1_0;
    reg signed [DATA_WIDTH-1:0] skew_r2_0, skew_r2_1;
    reg signed [DATA_WIDTH-1:0] skew_r3_0, skew_r3_1, skew_r3_2;

    always @(posedge clk) begin
        if (reset) begin
            skew_r1_0 <= {DATA_WIDTH{1'b0}};
            skew_r2_0 <= {DATA_WIDTH{1'b0}};
            skew_r2_1 <= {DATA_WIDTH{1'b0}};
            skew_r3_0 <= {DATA_WIDTH{1'b0}};
            skew_r3_1 <= {DATA_WIDTH{1'b0}};
            skew_r3_2 <= {DATA_WIDTH{1'b0}};
        end else if (enable) begin
            skew_r1_0 <= act_in_r1;
            skew_r2_0 <= act_in_r2;
            skew_r2_1 <= skew_r2_0;
            skew_r3_0 <= act_in_r3;
            skew_r3_1 <= skew_r3_0;
            skew_r3_2 <= skew_r3_1;
        end
    end

    // Interconnect grids between the 16 mac_pe instances
    wire signed [DATA_WIDTH-1:0] act_wire  [0:3][0:4];
    wire signed [PSUM_WIDTH-1:0] psum_wire [0:4][0:3];

    assign act_wire[0][0] = act_in_r0;
    assign act_wire[1][0] = skew_r1_0;
    assign act_wire[2][0] = skew_r2_1;
    assign act_wire[3][0] = skew_r3_2;

    generate
        for (gc = 0; gc < 4; gc = gc + 1) begin : INIT_PSUM
            assign psum_wire[0][gc] = {PSUM_WIDTH{1'b0}};
        end

        for (gr = 0; gr < 4; gr = gr + 1) begin : ROW
            for (gc = 0; gc < 4; gc = gc + 1) begin : COL
                mac_pe #(
                    .DATA_WIDTH(DATA_WIDTH),
                    .PSUM_WIDTH(PSUM_WIDTH)
                ) u_pe (
                    .clk       (clk),
                    .reset     (reset),
                    .enable    (enable),
                    .act_in    (act_wire[gr][gc]),
                    .weight_in (w_mat[gr][gc]),
                    .psum_in   (psum_wire[gr][gc]),
                    .act_out   (act_wire[gr][gc+1]),
                    .psum_out  (psum_wire[gr+1][gc])
                );
            end
        end
    endgenerate

    // Output de-skew registers: col c delayed by (3 - c) cycles
    reg signed [PSUM_WIDTH-1:0] dsk_c0_0, dsk_c0_1, dsk_c0_2;
    reg signed [PSUM_WIDTH-1:0] dsk_c1_0, dsk_c1_1;
    reg signed [PSUM_WIDTH-1:0] dsk_c2_0;

    // 7-cycle pipeline valid tracker
    reg [6:0] valid_sr;

    always @(posedge clk) begin
        if (reset) begin
            dsk_c0_0 <= {PSUM_WIDTH{1'b0}};
            dsk_c0_1 <= {PSUM_WIDTH{1'b0}};
            dsk_c0_2 <= {PSUM_WIDTH{1'b0}};
            dsk_c1_0 <= {PSUM_WIDTH{1'b0}};
            dsk_c1_1 <= {PSUM_WIDTH{1'b0}};
            dsk_c2_0 <= {PSUM_WIDTH{1'b0}};
            valid_sr <= 7'd0;
        end else if (enable) begin
            dsk_c0_0 <= psum_wire[4][0];
            dsk_c0_1 <= dsk_c0_0;
            dsk_c0_2 <= dsk_c0_1;

            dsk_c1_0 <= psum_wire[4][1];
            dsk_c1_1 <= dsk_c1_0;

            dsk_c2_0 <= psum_wire[4][2];

            valid_sr <= {valid_sr[5:0], valid_in};
        end
    end

    assign psum_out_c0 = dsk_c0_2;
    assign psum_out_c1 = dsk_c1_1;
    assign psum_out_c2 = dsk_c2_0;
    assign psum_out_c3 = psum_wire[4][3];
    assign valid_out   = valid_sr[6];

endmodule