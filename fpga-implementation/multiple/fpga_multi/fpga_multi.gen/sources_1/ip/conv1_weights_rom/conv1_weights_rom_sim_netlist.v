// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Dec 29 23:05:55 2026
// Host        : Sathvik running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/sathv/OneDrive/Desktop/project-work/mini-project/fpga-implementation/multiple/fpga_multi/fpga_multi.gen/sources_1/ip/conv1_weights_rom/conv1_weights_rom_sim_netlist.v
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
    ena,
    wea,
    addra,
    dina,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [5:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [7:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [7:0]douta;

  wire [5:0]addra;
  wire clka;
  wire [7:0]dina;
  wire [7:0]douta;
  wire ena;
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
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "1" *) 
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
  (* C_XDEVICEFAMILY = "artix7" *) 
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
        .ena(ena),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 20832)
`pragma protect data_block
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
dVPuZyDJQNIk/2rU1EcD5WgA8cyJ4pTYuXQk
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
