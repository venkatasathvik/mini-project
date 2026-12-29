// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Dec 29 23:05:54 2026
// Host        : Sathvik running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ conv1_weights_rom_sim_netlist.v
// Design      : conv1_weights_rom
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "conv1_weights_rom,blk_mem_gen_v8_4_12,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_12,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 20800)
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
