// Copyright (C) 1991-2011 Altera Corporation
// Your use of Altera Corporation's design tools, logic functions 
// and other software and tools, and its AMPP partner logic 
// functions, and any output files from any of the foregoing 
// (including device programming or simulation files), and any 
// associated documentation or information are expressly subject 
// to the terms and conditions of the Altera Program License 
// Subscription Agreement, Altera MegaCore Function License 
// Agreement, or other applicable license agreement, including, 
// without limitation, that your use is for the sole purpose of 
// programming logic devices manufactured by Altera and sold by 
// Altera or its authorized distributors.  Please refer to the 
// applicable agreement for further details.

// PROGRAM		"Quartus II 64-Bit"
// VERSION		"Version 11.0 Build 208 07/03/2011 Service Pack 1 SJ Full Version"
// CREATED		"Tue Jul 11 13:09:29 2017"

module checkcutoff(
	clk8k,
	b_type,
	rx_ch1_shk,
	rx_ch2_shk,
	shk_ch1,
	shk_ch2,
	CH1,
	CH2
);


input wire	clk8k;
input wire	b_type;
input wire	[1:0] rx_ch1_shk;
input wire	[1:0] rx_ch2_shk;
input wire	[1:0] shk_ch1;
input wire	[1:0] shk_ch2;
output wire	CH1;
output wire	CH2;






checklinecutoff	b2v_inst19(
	.btype(b_type),
	.clk8k(clk8k),
	.rx_shk_ch(rx_ch1_shk),
	.shk_ch(shk_ch1),
	.enable(CH1));
	defparam	b2v_inst19.SM1SDELAY = 4'b0010;
	defparam	b2v_inst19.SM2SWAIT = 4'b1000;
	defparam	b2v_inst19.SMCHECKING = 4'b0001;
	defparam	b2v_inst19.SMONHOOK = 4'b0100;


checklinecutoff	b2v_inst27(
	.btype(b_type),
	.clk8k(clk8k),
	.rx_shk_ch(rx_ch2_shk),
	.shk_ch(shk_ch2),
	.enable(CH2));
	defparam	b2v_inst27.SM1SDELAY = 4'b0010;
	defparam	b2v_inst27.SM2SWAIT = 4'b1000;
	defparam	b2v_inst27.SMCHECKING = 4'b0001;
	defparam	b2v_inst27.SMONHOOK = 4'b0100;


endmodule
