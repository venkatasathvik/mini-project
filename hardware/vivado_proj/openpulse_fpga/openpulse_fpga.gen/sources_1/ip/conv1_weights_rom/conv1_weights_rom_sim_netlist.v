// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Dec 29 11:28:53 2026
// Host        : Sathvik running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {c:/Users/sathv/OneDrive/Desktop/project
//               work/mini-project/hardware/vivado_proj/openpulse_fpga/openpulse_fpga.gen/sources_1/ip/conv1_weights_rom/conv1_weights_rom_sim_netlist.v}
// Design      : conv1_weights_rom
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "conv1_weights_rom,blk_mem_gen_v8_4_12,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_12,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module conv1_weights_rom
   (clka,
    wea,
    addra,
    dina,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [5:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [7:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [7:0]douta;

  wire [5:0]addra;
  wire clka;
  wire [7:0]dina;
  wire [7:0]douta;
  wire [0:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [7:0]NLW_U0_doutb_UNCONNECTED;
  wire [5:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [5:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "6" *) 
  (* C_ADDRB_WIDTH = "6" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     2.54005 mW" *) 
  (* C_FAMILY = "spartan7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "0" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "conv1_weights_rom.mem" *) 
  (* C_INIT_FILE_NAME = "conv1_weights_rom.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "0" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "36" *) 
  (* C_READ_DEPTH_B = "36" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "8" *) 
  (* C_READ_WIDTH_B = "8" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "36" *) 
  (* C_WRITE_DEPTH_B = "36" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "8" *) 
  (* C_WRITE_WIDTH_B = "8" *) 
  (* C_XDEVICEFAMILY = "spartan7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  conv1_weights_rom_blk_mem_gen_v8_4_12 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[7:0]),
        .eccpipece(1'b0),
        .ena(1'b0),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[5:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[5:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[7:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
YqH9kwIC39+qbZg4PSfFsXuB9k9wnuxNryS/CfnEri6Ci9fSC6fsrQ/T/hnt3u/yolbJ8DJa1Qu6
Qnm24A9jLbA+fu3Nsmm6/rM6a4vU6OfVl/gTFd/CiWDutv6Dhn6Lim4uUNPahoOR/A2Yc4Zo2tdI
kMLO9gn9WlH2l3O2oXs=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
XJYO2VHd/cnMxQd3i7/2qRhl57dl+doEKuhAunQyv3vpGRG/jlNxj8PqrgLoF0HMdqE3qJUVE/oq
kBSapqjVjLDMOrNGQ+Tc6VGsKMZH8FE/TXHQJ/IM5Iuiu2eozEwwVUomF+7cfqn+9OsVsqCONQ1M
g0oRlangiqasJDhhMfnlGGqwAwmgWRGQA6dmhTuua1s8zdvIv540zY6p5au8cAKVhqyyKK7wbxEE
SGuFqX+NYoyRV+rfWCcWM+hJEmnWS8LNAKkd13YE2+17sPYzUdZ23DmTxXK6KlAxKFW27CBySUfg
qdNXp2DSs2KAQYih27pBNMuHfGbM/ATFPWFvxg==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
lYoEi/e8HsDTz6N11EDe/B/iitERmeYndlCklmCluwgb0N4W80JUGVlkd7NlRZHRNhxaNBJPkcjC
n61nO0tb17NwsMwjbY5TF8JWRYTNw1JXCFacvQYrdKv4/7QNQEtwVGiCLxFhOA8aHlWMZIrc2fri
VRMVWaEBcPwCGorlVIM=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QEw9fEsWFbdX0OQLvYs/gl+zyEOW3ak9TdQVaq+0AXXOT3LIqF7wDxJ6ZBnlf9mNbdsUVH5tAz1o
H8u7ihJl1L3THEvugW+TS8hkvVbEA9rKO2vV15KAj4Lla7UdFT/xDfe79RFarlLI7yGrubjgdoRi
QWy//UKsffG7IWNwmoSuppWiWB4ZHJtkunNyIkm70JPGyZF62VxJg1MTT+5LUbZG5vZjjuHZud9w
xJaKv1tFP/x8RVqLU5gPOqGqTW7/nKO2S+450Vo4D9vAmBVVcXpaL1EbSmCvQ+qJmcQKtf9qYFRV
Zko08hbpHjPxstqvTDro01jRzB8592m4xU2TWA==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
TC7q853CWBPPJgbRfgDV1lmjUwSAtliljShAyNFg8sfRfwDzchthzoSPH1UCHV++E2JXacEKq1lB
UWsNP92U4Xh0/Gu+6esOI0pJb8I+TRTxyBN1I4cRQEfQHcwfhbSdeH3yX9OV3opLEqYmT37hWU+J
zCawYnxVESI0FtRzEXve9gdEWlrKKckrT/hp4mvxxOjvOkOSQBvy0elgUOqh6mEOZl+JnUbsR+Wm
CoZLE1eefMZy3FnVmyDNPv3JPXi88aLXMyimal0MYFkTiS4XJiGT3eAIMIbksehXY+eYi/KFpZWQ
GHpX+lG3UmiWWLwyPakFwKEHbrBc70AlJ2eV9g==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
j9nmCKgjPWNChPbpSW6EWLrMA6oCG2JGPoum8px09v0PEAh0DRXZi0J8HPzXUsZgOEMcKpA7X54u
YFcDDCLAQ+urha/eSPbQYHQh4yGCursxAQ1C6LEyNQ2wJ0eLlO2bJeAl/gof06zqsYVM2lLJVNv5
wao1k2bmgPdfpfY3c9vPD0fSMuZPS41EoRS0cQhO5GTZnKdjxm6tEUL3GnTjB8ynSCIbCJUsMtAX
4FRHNa52gudx5B5fagR+lXgFhE7e++rWTJELr7SYB+r5Es8qZLTpCH8TrQxEkV0rY/+e4sAjNE2D
gHw8GD7VcUtc15B8y1BbVmh29qc8Nd3V2i/miA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
UkCD6I/Vye4qNoNoa3hIexBXG3xyKUJPAHAjIo7UcNVCDXpMQiYEtPDqExZMfiPlJn2nswCYIfIJ
FYWqMCloKSQyyI/7yZ2EtbyWEklb/P5IyZyvGi6hhFUo/JFTb12b4bK0gZPr+bCDdlVQKTx5GVHz
wptdUJO2omSj8axVMPbLRRtVzlJIZ29dTJ2ATXVXAcBxPnFfHRAMnYYKLeeLExX61vQvpqrkLQHm
XG7hpVzJi56gYKAzxa2BLq072OCVpVS70bfWlhlSTVcSlCrUf+EcarEk4FD8+Ih2NCvrqremG6yn
TtcBn8Xr8M/6zhOYvLi6AD6eArDMKA8n+Ccv8A==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
A5y5QVZU8yjPexRVPioSiAGohCHD5DX5FVobuMyhcgQRExLUhPvnnS8HOtxTj/2IapEcz68gFMGG
Hpi+m725u85/om/Vze9pGIW9Mn328Kz2FIg3W5EvGstfGwY+48LiAGAmTR269JS4lJGVYWYOz7Xk
S8cEsFd2m7j8iyKtARJzD90+UdXq/cIIh725jC9i8nbgxB364zddvm1Z/DF3JRw1qFp6GGcuRai1
KNcJ1j8c9wtIgktpsteU3e5+bxHEw8NT3gWXUFYjm00NDq97Jals8Jjktmum2nQxoF7ivPacfEey
gnSF6jRMkTsZObzc30hAhs0CEtc33hZLhPLHSn8pQ0WyvKJLHdd5s2yckgTZtqxC1Sbwe7WEgNXe
ZMX3pIkz+aoXsAL7GBLyVBMVQcyMoF0w8QGAaTe8sqatABwPqXidYRqNROTf62IYcMpV89XYgaTv
EwIn/oni9KOFd2BFVxRZbFGGC4IjvigsTBUijI+Dk6kVnDh240clGcc4

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Omtp+lCaqUx7Z4qdFj2zrN8LpCkit2eX4hlMtig+ielGm/x4FSZkpjoFmiqdKFPi2eg0pg09MSai
XyGH68UzAR7Xrj8f1jlIoUmMKp4GcxfdqfTeuu7kWGOJEP6cvgTjSJFj2gawDv7f4yZcltnK2x0L
e4GW/rBTmGvZtKWb2ahjINLxPuh3dDaSaWdb+zVgbtyrI5FrjxBkq+aOxSjyNsqnCx1L0uWbxnkl
88NbXN3dTaECXHNm/fsleayM5hKis7kTv9BFajJMGy+BhQlmIYpE+F5zchnTTFUFJZCz1sX9Fc8e
HcY7irB8mR3ajdzjUZLBQEMktp096Nheq3U75A==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
hpeBLwN9x2ZFDwroYLlUe5GjjDepHik2l0c2s3/6S7JPCRkzQSyt2V1Ad/JewAs/QNp5SXSbYYB4
rQl0My1LDMF3xw43r0g2IbcyHVpPhGp0W5msuQdF67afnsRv90iJYWLMI3QkYGCTWAzl4HrLxFSg
3z8XZRK670IcxznOrlvgHmIKsvubZrBkuc1EynrVb9Nw16QnIx2rc4WgcEXeFf+4i1RoYLDd3gXK
NFCNMdtaRYUThunFP6Z4ViZ5UnDmKq+IMhd31jTaqIlWOBDxPI1+v5RJYxIyTbn4rxlKR2fNbl5/
z4OUjBTd+1GH3I2OXlqmAOvIhpe2Z2HH7nZu/A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Mt2RhTSUwEIEWeNARbyL+EdfS1UF6nPaL/fKl/7oO2gina93egwCWDLl1fbBtkfaPco0cu4MJ9K3
OraAsyHRlY+MNShmJ1LzAIA1LjZx4y55lu9dlQqSUXR7AW7wVbkg1864mK+hM/1XygU0jvebKNW9
B7xSER+asLO6pxi0mt7uC2PHxLPAYEszFhmnap82TtbDGdQ2qtyekY+ngs+N2fAdsblxVwJruiMl
e6XJ127M8N1mYwhWU2HtRpBOSnnKoHgD9fG51XK/rhk8DxT66QnX9uLPB+H25eDupBJGi1Y5o6x8
hOwZiSUVlBLh7brfzevh7+eRn+7es6wBas0+3w==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 20560)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
