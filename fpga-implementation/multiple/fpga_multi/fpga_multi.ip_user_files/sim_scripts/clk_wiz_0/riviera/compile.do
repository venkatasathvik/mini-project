transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/xil_defaultlib

vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xpm  -incr  +define+SIM_FRAME_OVERRIDE=1 "+incdir+../../../ipstatic" "+incdir+D:/sathvik/programs/2025.2/Vivado/data/rsb/busdef" -l xpm -l xil_defaultlib \
"D:/sathvik/programs/2025.2/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/sathvik/programs/2025.2/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"D:/sathvik/programs/2025.2/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -v2k5  +define+SIM_FRAME_OVERRIDE=1 "+incdir+../../../ipstatic" "+incdir+D:/sathvik/programs/2025.2/Vivado/data/rsb/busdef" -l xpm -l xil_defaultlib \
"../../../../fpga_multi.gen/sources_1/ip/clk_wiz_0/clk_wiz_0_clk_wiz.v" \
"../../../../fpga_multi.gen/sources_1/ip/clk_wiz_0/clk_wiz_0.v" \

vlog -work xil_defaultlib \
"glbl.v"

