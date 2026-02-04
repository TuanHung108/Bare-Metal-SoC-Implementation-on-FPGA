// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (lin64) Build 5239630 Fri Nov 08 22:34:34 MST 2024
// Date        : Wed Sep 17 17:00:37 2025
// Host        : hung-pham running 64-bit Ubuntu 22.04.5 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/hung/Documents/workingspace/labs/lab3/lab3/lab3.gen/sources_1/bd/system/ip/system_axi_bram_ctrl_0_bram_0/system_axi_bram_ctrl_0_bram_0_sim_netlist.v
// Design      : system_axi_bram_ctrl_0_bram_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_axi_bram_ctrl_0_bram_0,blk_mem_gen_v8_4_9,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_9,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module system_axi_bram_ctrl_0_bram_0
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
  system_axi_bram_ctrl_0_bram_0_blk_mem_gen_v8_4_9 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 52864)
`pragma protect data_block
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
HJyE46mp31tDNsCeK507wHj1wLR5PDe4/w==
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
