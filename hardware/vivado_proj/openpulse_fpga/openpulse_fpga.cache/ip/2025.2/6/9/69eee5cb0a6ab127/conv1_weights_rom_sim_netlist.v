// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Sun Nov 29 19:47:08 2026
// Host        : Sathvik running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ conv1_weights_rom_sim_netlist.v
// Design      : conv1_weights_rom
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "conv1_weights_rom,blk_mem_gen_v8_4_12,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_12,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_12 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 20544)
`pragma protect data_block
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
RkedzX4A30W/vMBd79+mC2GuT301OtV0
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
