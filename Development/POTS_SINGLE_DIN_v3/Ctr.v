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
// CREATED		"Mon Jun 06 15:05:38 2016"

module Ctr(
	fxs_cs,
	en_ring,
	fxo_hook_chg,
	fshk2,
	fshk1,
	clk,
	fxs_hook,
	torc,
	led
);


input wire	fxs_cs;
input wire	en_ring;
input wire	fxo_hook_chg;
input wire	fshk2;
input wire	fshk1;
input wire	clk;
output wire	fxs_hook;
output wire	torc;
output wire	led;

wire	clk8k;
wire	[1:0] shk;
wire	torc_ALTERA_SYNTHESIZED;
wire	SYNTHESIZED_WIRE_10;
wire	SYNTHESIZED_WIRE_1;
wire	SYNTHESIZED_WIRE_2;
wire	SYNTHESIZED_WIRE_4;
wire	SYNTHESIZED_WIRE_6;
wire	SYNTHESIZED_WIRE_7;
wire	SYNTHESIZED_WIRE_8;
wire	SYNTHESIZED_WIRE_9;

assign	fxs_hook = SYNTHESIZED_WIRE_6;




fxoled	b2v_inst(
	.rc(torc_ALTERA_SYNTHESIZED),
	.b_type(SYNTHESIZED_WIRE_10),
	.shk(shk),
	.flash(SYNTHESIZED_WIRE_7));

assign	led = SYNTHESIZED_WIRE_1 | SYNTHESIZED_WIRE_2;


hookcheck	b2v_inst11(
	.shk1(shk[0]),
	.shk2(shk[1]),
	.hstat(SYNTHESIZED_WIRE_6));


\21mux 	b2v_inst15(
	.S(SYNTHESIZED_WIRE_10),
	.B(fxo_hook_chg),
	.A(SYNTHESIZED_WIRE_4),
	.Y(torc_ALTERA_SYNTHESIZED));

assign	SYNTHESIZED_WIRE_10 =  ~fxs_cs;


clk1s	b2v_inst2(
	.clk8192(clk8k),
	.clk(SYNTHESIZED_WIRE_9));


\21mux 	b2v_inst21(
	.S(SYNTHESIZED_WIRE_10),
	.B(torc_ALTERA_SYNTHESIZED),
	.A(SYNTHESIZED_WIRE_6),
	.Y(SYNTHESIZED_WIRE_2));


ctrled	b2v_inst3(
	.clk8k(clk8k),
	.clk10(SYNTHESIZED_WIRE_8));

assign	SYNTHESIZED_WIRE_1 = SYNTHESIZED_WIRE_7 & SYNTHESIZED_WIRE_8;


ringctr	b2v_inst8(
	.clk1s(SYNTHESIZED_WIRE_9),
	.enable(en_ring),
	.ring(SYNTHESIZED_WIRE_4));

assign	torc = torc_ALTERA_SYNTHESIZED;
assign	clk8k = clk;
assign	shk[0] = fshk1;
assign	shk[1] = fshk2;

endmodule
