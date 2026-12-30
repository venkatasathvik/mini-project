vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib

vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xpm  -incr -mfcu  -sv  +define+SIM_FRAME_OVERRIDE=1 "+incdir+../../../ipstatic" "+incdir+D:/sathvik/programs/2025.2/Vivado/data/rsb/busdef" \
"D:/sathvik/programs/2025.2/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/sathvik/programs/2025.2/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93  \
"D:/sathvik/programs/2025.2/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -mfcu   +define+SIM_FRAME_OVERRIDE=1 "+incdir+../../../ipstatic" "+incdir+D:/sathvik/programs/2025.2/Vivado/data/rsb/busdef" \
"../../../../fpga_multi.gen/sources_1/ip/clk_wiz_0/clk_wiz_0_clk_wiz.v" \
"../../../../fpga_multi.gen/sources_1/ip/clk_wiz_0/clk_wiz_0.v" \

vlog -work xil_defaultlib \
"glbl.v"

