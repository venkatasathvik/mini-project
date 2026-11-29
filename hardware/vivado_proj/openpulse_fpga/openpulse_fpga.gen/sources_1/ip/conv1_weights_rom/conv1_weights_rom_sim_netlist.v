// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Sun Nov 29 19:47:09 2026
// Host        : Sathvik running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {c:/Users/sathv/OneDrive/Desktop/project
//               work/mini-project/hardware/vivado_proj/openpulse_fpga/openpulse_fpga.gen/sources_1/ip/conv1_weights_rom/conv1_weights_rom_sim_netlist.v}
// Design      : conv1_weights_rom
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7s50csga324-1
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
