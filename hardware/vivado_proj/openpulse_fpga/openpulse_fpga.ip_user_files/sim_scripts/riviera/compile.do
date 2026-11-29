transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/xil_defaultlib

vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xpm  -incr "+incdir+D:/sathvik/programs/2025.2/Vivado/data/rsb/busdef" -l xpm -l xil_defaultlib \
"D:/sathvik/programs/2025.2/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"D:/sathvik/programs/2025.2/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+D:/sathvik/programs/2025.2/Vivado/data/rsb/busdef" -l xpm -l xil_defaultlib \
"../../../../../rtl/mac_pe.v" \
"../../../../../rtl/systolic_array_4x4.v" \
"../../../../../sim/tb_systolic_array_4x4.v" \

vlog -work xil_defaultlib \
"glbl.v"

