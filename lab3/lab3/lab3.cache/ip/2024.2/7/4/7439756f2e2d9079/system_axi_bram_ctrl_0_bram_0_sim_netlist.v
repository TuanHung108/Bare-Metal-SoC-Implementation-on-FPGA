// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (lin64) Build 5239630 Fri Nov 08 22:34:34 MST 2024
// Date        : Wed Sep 17 17:00:36 2025
// Host        : hung-pham running 64-bit Ubuntu 22.04.5 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ system_axi_bram_ctrl_0_bram_0_sim_netlist.v
// Design      : system_axi_bram_ctrl_0_bram_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_axi_bram_ctrl_0_bram_0,blk_mem_gen_v8_4_9,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_9,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clka,
    rsta,
    ena,
    wea,
    addra,
    dina,
    douta,
    rsta_busy);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA RST" *) input rsta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [31:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  output rsta_busy;

  wire [31:0]addra;
  wire clka;
  wire [31:0]dina;
  wire [31:0]douta;
  wire ena;
  wire rsta;
  wire rsta_busy;
  wire [3:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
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
  wire [31:0]NLW_U0_doutb_UNCONNECTED;
  wire [31:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "32" *) 
  (* C_ADDRB_WIDTH = "32" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "8" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "2" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "1" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "1" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     5.3746 mW" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "1" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "NONE" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "0" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "2048" *) 
  (* C_READ_DEPTH_B = "2048" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "1" *) 
  (* C_USE_BYTE_WEA = "1" *) 
  (* C_USE_BYTE_WEB = "1" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "4" *) 
  (* C_WEB_WIDTH = "4" *) 
  (* C_WRITE_DEPTH_A = "2048" *) 
  (* C_WRITE_DEPTH_B = "2048" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_9 U0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra[12:2],1'b0,1'b0}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[31:0]),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[31:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(rsta),
        .rsta_busy(rsta_busy),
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
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[31:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web({1'b0,1'b0,1'b0,1'b0}));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2024.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
FPXllyX2NFs/RMngGqZy2bLYbZr92CdofeZrJOHklWXExpaPgHNYp2Lzm4MnflbnrfSkCmLwwKT5
zfRgEip7FKQ5Zhb73p0MAIADixBZ/ZRt4hQkJL0T9brm0waLHfanjnov2aCX6jN3LbQc3ujmDga6
Dd73k78u4xjRTDv1/P4=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
kr7VKKvChFoiyRCReag+OvU3jnmG9pN0cv+BxhNmMKLthg/ksgNZyU3L+fQ7cmIQELtlUjwjkBAP
Jjq5RsCnHbJxj+Ys1GNhriiBsxLqxWCP8onhAVvgZN2xZFOih0UWpqlU8NVP8Eww1ohvkDgxTstC
3kDmYehxIUJjqCC/mgRZmuezqugrFdubYmBoz16tUvD17iA5qqCIMS9xSIXYp2LBNekmWEwrVqzu
R4koEo4UlXl/CEw0XY3QvMoHnlXgu6N/6sc+nxZtKSwjiMVvGnZE9UVvJPAC3Hn3zKFGlK53mmGO
Tj0dWzhwX0ahSYzkyJC/HLdbGZmriL2UNvDyFw==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
CaLc9FGt3AdRHfNtGAsGFY/QEvHY1Vv4TvvgCDsdDMqiuDeLizFJDJeskBWjeKDoE2cufK8TxiBq
mySRQNJoeOKnxTiDdf+Rx6m0iR6h/YeswegYwgghpM5KVrl6mSwF3+4yEovPM7a+9ArDQ5vl+WT8
SilNGzyW0KnTwe7+szs=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
cEnudSW1X71p0Xuq6jrXOxHnBku87IA0RA3zKqmeZHZM0r+9rEm5MSzX8RecnQ994yiqeyxbIH2l
fGEzUzr0ZzryS3fkf2LnJuB39f2YARW9eVCSiaeWaraZuY1l89T+h3vgdlurS/1LIraYLS1MyOXa
6F1LAcQp3W4OO4ctc3q1FRMZGldRS1biMsKwJ8Lxj8NEOm67UfgFrJNQAxbVXEfbWRWhKtwNxcTB
JbgC8j4EHkIA46mzoHloeBAL6KieplQUBjKXSSTb66rxglbFhWLy+mirROHcocu9J4ZbvTRYZEww
4lso1lqAllVLAoKYqa3WImZuSRoTbGDngBt9Lg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
rOyI+x4PlmKcVSFoN3oKgSYpVlmYxc194Ej04il/YmBg10xopy4zmtu5sdCP/uGSNYcNGWeAiw01
mNf98KyNgTUFXruHCA38qjhhEIvl4vfWWn3W3mFRxrIuwmnreT6qTvgMaxIkCdVBDP7Iy7O6WmCf
3Va5X5hnCHhtXgX5UYniBHiLjmupv63B8XMAYDH2n6mQ3H0DF7mtb7psBafd0Z6+IWUbmzwMtKrf
ZrRJBGAhNT0i1KrEjEh/rWjN7Z7N32zQ+Pl1kc5gYCQIX5McfdTdqSaRVXZ/HF90ymS7/8d5LDyj
Er+ORdcjnOn6oAyY4PuUUl4OYUHv5k+RglTe5Q==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2023_11", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
bJa7kPSpDipzoJoQu1APEjc8vFLqBfQZK/grZvWijD7/FgMTerFCWLUY6n8DWeGdvjXvTeyrqCHE
2rP/H57wUqPC8tIJlGm6ZYQGjZ3TgYqLrJshDE5zYMTO//q0vuSraWvZP7A7SLuW6y7tFE/nplpx
L8gbYORx6j70okGUwnamCMS9yhFr7Z2QTJne1k4GNFGvy66URk3k5cBPl5j4/1yc4xGV+aWYl6L8
q8RorRU/CltObHKrji/jdiY1WtdGrkpRyCEFc+XNPazL9xSLLu5bz6XlvKwoks+8a5KYT/VFUovM
JbM0bpAXM8Z7rGaPuXjqXtZBg5praTZLu/WNcA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PYKBDinOGc/kIVdFzXrz2wA4/QNFxLDrQfTWfR5TjYE6bm49vrZi0bawcr9HXp4OP1+XxPLB3oCP
oV5e/rYeDln531ebt8yEg27XCoSHEX4FU8oG8aBJ8fqgWayOnAMJt025WodOxuZXbhT1zPo7J3uh
6iO9Mv7RtYE2fZ1W+G8oN//FTOEJYPWlKYnt0cDeZrN3I4rHHptZHuu7l8T+df0PYea3x6U3Mvkl
ojZ+TwQtdu0NuYY5j3QNgx3+W2XYq1M773FAnEz/deW54EjE+jf1jjrBk2pl8SYxeKuutS15oPVF
eHdqXYVcJxoUY5JH8z04lITKEnZ4oq6sYS6dog==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
tl+2vFCWZ583gQGsVC7oopz2NCKBiJ9uOHYBGzJZheOHJMqI/ehNvo25l710eBx00tztXzM30AH6
ZhAJg+kJwE2jO0MV5fmG5dnwXmLqoGEJMBs7xwWxvYK7w/0z9M0AJKD7HnuC+IiLhNU/fIxyuE+I
+vWqp//RcfY0tMMp2I2J1yEW6GUahS1ve/4JchssZ7Xu7VthoSDWXMQWATbvsUsDzeSo2+Ruz8Kq
Dc05HqEU8NgBxDPPEKLCcdKLp4byglwj7iCAtCjsPy8P18qjgb2sycFjNgmaiNMMB51WqeD+hneG
hLOue9bqVdEojkrb3q4WbsGZKz0bAGsryxslOlYHP1b8vey3yI2ixA80wyERe8d3GRIeZiSxGykH
qWxsE6x/iyi8QRb5mXZPMApA+Fln8tYmn7+1rFCm8gF4gJWhr1PsSJqTi658symGrzT0Ghjvf2QL
SvvoaeNdy0pOsWs7jLBFndd4GiFA+9K6Y33sziLToU9EvvFokENIslod

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
oYiCujFRj1F3wKsGZlHR9niEtR9MLXEVAVfy+f/3xrmpW6Ye5a+fBCvm4TH+iRQefGHNdMPnzTNW
K/pEPAS9uMJjOdFiu+APT+LYrSRnEg4W0dX5buSDGM6LBWAuMseoTMjbJJoYDGLRckJgW43E30mX
ej4823nkbfwc+Ecbrup825qLyv8RTQLNHafvJA5lSapdqXwnlOIYRmcHn+sfAh5pGv9kW9aokcdh
ObR2XYxX99rYloyvz3x0pmjxD5ILW4SQMB1IUEuuyqX6eb5IQ+kZ41hjvsHIuQH29vzpCfV9Jqha
WC5yxxK1R+cleZSKD1H1gVzbTei8uFs/91Bgeg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
urNc+S8AFPj+GVFdqJE5V7P8O6QI6MA3nkwYb8NKbYbVufnXKg6voJIRYYeYr7EOa8mrqirozWbY
Lln9SLWnkaAy2LvL/N6WahoQdCt++4RH+xe768XvSrVUFPrIwZRixqMLurc/tPov4i5P/ukZKl18
ZPZvXRzUNlvCZnMPcF+5QCQihqPbjcZ0YyGgWgX/ipTGG3sNqmylGN7qLa4Rgqu/mB5a2xVyu5Wc
911+/X3VVFx697WVaP5V0SbOzYN8R8+8B8kdznwixMA+f4lSbBXyRysVOSzYjo8bKEMqyKMVBQn9
xDmEuV0DvVWXdO7VPvWA1LuJFwS07OxeI2GCcQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QcP7fsLZxaDrG29e9HQeXfu2TsKsdyW7Yc1vWct6lbmDEfXkWMU1fFWSPIjPzRc9UOnfEu0bRn+B
D+8MWokqes3WF7txljBmgUPiNGZ8arUU6ENa/IY/Wv7iaB/ZKM5PtdnFAkjDIrYyKFCTz/U6Yzwi
hBGGarK/wYQOLzeeKRewiPTiNUL7tztWuMZ1t1msxD951EeKrwjrjcXIIuf/TzrOGUOlWgjHlnrl
4Q/lfMAnRLBNTSWG+5wWewCE8jK2X/gJ5AV4p3x1WP3+JglbxpP39l3pzedXqciZPbuz2XlFnRPV
KByaUaAShzJ56p8+0HjWebibqQdieGNPiPWW0Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 52768)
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
