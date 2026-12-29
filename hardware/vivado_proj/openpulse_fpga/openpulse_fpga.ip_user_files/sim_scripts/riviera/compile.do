transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/blk_mem_gen_v8_4_12
vlib riviera/xil_defaultlib

vmap xpm riviera/xpm
vmap blk_mem_gen_v8_4_12 riviera/blk_mem_gen_v8_4_12
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xpm  -incr "+incdir+D:/sathvik/programs/2025.2/Vivado/data/rsb/busdef" "+incdir+../../../openpulse_fpga.gen/sources_1/ip/clk_wiz_0" -l xpm -l blk_mem_gen_v8_4_12 -l xil_defaultlib \
"D:/sathvik/programs/2025.2/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/sathvik/programs/2025.2/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"D:/sathvik/programs/2025.2/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work blk_mem_gen_v8_4_12  -incr -v2k5 "+incdir+D:/sathvik/programs/2025.2/Vivado/data/rsb/busdef" "+incdir+../../../openpulse_fpga.gen/sources_1/ip/clk_wiz_0" -l xpm -l blk_mem_gen_v8_4_12 -l xil_defaultlib \
"../../ipstatic/simulation/blk_mem_gen_v8_4.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+D:/sathvik/programs/2025.2/Vivado/data/rsb/busdef" "+incdir+../../../openpulse_fpga.gen/sources_1/ip/clk_wiz_0" -l xpm -l blk_mem_gen_v8_4_12 -l xil_defaultlib \
"../../../openpulse_fpga.gen/sources_1/ip/fc_weights_rom/sim/fc_weights_rom.v" \
"../../../openpulse_fpga.gen/sources_1/ip/frame_img_rom/sim/frame_img_rom.v" \
"../../../openpulse_fpga.gen/sources_1/ip/conv1_weights_rom/sim/conv1_weights_rom.v" \
"../../../../../rtl/mac_pe.v" \
"../../../../../rtl/openpulse_top.v" \
"../../../../../rtl/systolic_array_4x4.v" \
"../../../../../rtl/vpg_top.v" \
"../../../../../sim/tb_openpulse_top.v" \

vlog -work xil_defaultlib \
"glbl.v"

