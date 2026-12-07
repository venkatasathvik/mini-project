`timescale 1ns / 1ps

module conv1_weights_rom (
    input  wire       clka,
    input  wire [5:0] addra,
    output reg  [7:0] douta
);
    reg [7:0] mem [0:35];
    initial begin
        $readmemh("conv1_weights.hex", mem);
        douta = 8'd0;
    end
    always @(posedge clka) begin
        douta <= mem[addra];
    end
endmodule

module fc_weights_rom (
    input  wire        clka,
    input  wire [13:0] addra,
    output reg  [7:0]  douta
);
    reg [7:0] mem [0:16383];
    initial begin
        $readmemh("fc_weights.hex", mem);
        douta = 8'd0;
    end
    always @(posedge clka) begin
        douta <= mem[addra];
    end
endmodule

module frame_img_rom (
    input  wire        clka,
    input  wire [13:0] addra,
    output reg  [7:0]  douta
);
    localparam integer NUM_TILES = 20; // Must match 2 * NUM_PER_CLASS in prep_batch.py
    reg [7:0] mem [0:(NUM_TILES * 16384) - 1];
    integer tile_idx;

    initial begin
        tile_idx = 0;
        $readmemh("batch_tiles.hex", mem);
        douta = 8'd0;
    end

    always @(posedge clka) begin
        douta <= mem[(tile_idx * 16384) + addra];
    end
endmodule