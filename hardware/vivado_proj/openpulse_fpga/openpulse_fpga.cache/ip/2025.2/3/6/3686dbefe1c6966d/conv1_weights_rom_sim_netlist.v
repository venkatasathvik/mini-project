// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Dec 29 11:28:52 2026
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
yzexzrb1f4NVe5OZxmtN9KrsrF1RudX6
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
