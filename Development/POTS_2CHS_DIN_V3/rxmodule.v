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
// CREATED		"Mon Dec 04 14:57:08 2017"

module rxmodule(
	status,
	clk2m,
	clk320,
	clk128,
	rx,
	recv_clk,
	m1,
	m2,
	sender,
	tp,
	io,
	dr,
	fsr,
	rx_ch1_shk,
	rx_ch2_shk
);


input wire	status;
input wire	clk2m;
input wire	clk320;
input wire	clk128;
input wire	rx;
output wire	recv_clk;
output wire	m1;
output wire	m2;
output wire	sender;
output wire	tp;
output wire	io;
output wire	[1:0] dr;
output wire	[1:0] fsr;
output wire	[1:0] rx_ch1_shk;
output wire	[1:0] rx_ch2_shk;

wire	[1:0] ch1_shk_new;
wire	[1:0] ch1_shk_old;
wire	[1:0] ch2_shk_new;
wire	[1:0] ch2_shk_old;
wire	clk1;
wire	clk2;
wire	clk3;
wire	done;
wire	[2:1] io_ALTERA_SYNTHESIZED;
wire	rdreq1;
wire	rdreq2;
wire	ready;
wire	recv_clk_ALTERA_SYNTHESIZED;
wire	rxd;
wire	sender_new;
wire	sender_old;
wire	v1;
wire	v2;
wire	valid1;
wire	valid2;
wire	SYNTHESIZED_WIRE_0;
wire	[15:0] SYNTHESIZED_WIRE_1;
wire	SYNTHESIZED_WIRE_2;
wire	[15:0] SYNTHESIZED_WIRE_3;
wire	SYNTHESIZED_WIRE_10;
wire	[15:0] SYNTHESIZED_WIRE_5;
wire	SYNTHESIZED_WIRE_6;
wire	[15:0] SYNTHESIZED_WIRE_8;
wire	[15:0] SYNTHESIZED_WIRE_9;





rxsel	b2v_inst(
	.sender_new(sender_new),
	.io2(io_ALTERA_SYNTHESIZED[2]),
	.v2(v2),
	.v1(v1),
	.sender_old(sender_old),
	.io1(io_ALTERA_SYNTHESIZED[1]),
	.ch1_shk_new(ch1_shk_new),
	.ch1_shk_old(ch1_shk_old),
	.ch2_shk_new(ch2_shk_new),
	.ch2_shk_old(ch2_shk_old),
	.sender(sender),
	.io(io),
	.rx_ch1_shk(rx_ch1_shk),
	.rx_ch2_shk(rx_ch2_shk));


bitsync_low	b2v_inst1(
	.code_in(rxd),
	.clk_high(clk2),
	.clk(recv_clk_ALTERA_SYNTHESIZED));


receiver	b2v_inst12(
	.rx(rxd),
	.s(status),
	.clk(clk1),
	.ready(SYNTHESIZED_WIRE_0),
	
	.sender(sender_new),
	.v2(v2),
	.io(io_ALTERA_SYNTHESIZED[2]),
	.data(SYNTHESIZED_WIRE_1),
	.shk1(ch1_shk_new),
	.shk2(ch2_shk_new));


fifo2	b2v_inst13(
	.wrreq(SYNTHESIZED_WIRE_0),
	.wrclk(clk1),
	.rdreq(rdreq2),
	.rdclk(clk2m),
	.data(SYNTHESIZED_WIRE_1),
	.rdempty(SYNTHESIZED_WIRE_2),
	.q(SYNTHESIZED_WIRE_8));

assign	valid2 =  ~SYNTHESIZED_WIRE_2;


recv_4heads	b2v_inst18(
	.s(status),
	.rx(rxd),
	.clk(recv_clk_ALTERA_SYNTHESIZED),
	.sender(sender_old),
	.ready(ready),
	.v1(v1),
	
	.io(io_ALTERA_SYNTHESIZED[1]),
	.data(SYNTHESIZED_WIRE_3),
	.shk1(ch1_shk_old),
	.shk2(ch2_shk_old));


fifo0	b2v_inst2(
	.wrreq(ready),
	.wrclk(recv_clk_ALTERA_SYNTHESIZED),
	.rdreq(rdreq1),
	.rdclk(clk2m),
	.data(SYNTHESIZED_WIRE_3),
	.rdempty(SYNTHESIZED_WIRE_6),
	.q(SYNTHESIZED_WIRE_9));


high_bitsync	b2v_inst3(
	.code_in(rxd),
	.clk_high(clk3),
	.clk(clk1));


piso	b2v_inst4(
	.valid2(valid2),
	.valid1(valid1),
	.sel(SYNTHESIZED_WIRE_10),
	.status(status),
	.clk2m(clk2m),
	.data(SYNTHESIZED_WIRE_5),
	.rdreq2(rdreq2),
	.rdreq1(rdreq1),
	.dr(dr),
	.fsr(fsr));

assign	valid1 =  ~SYNTHESIZED_WIRE_6;


busmux_0	b2v_inst6(
	.sel(SYNTHESIZED_WIRE_10),
	.dataa(SYNTHESIZED_WIRE_8),
	.datab(SYNTHESIZED_WIRE_9),
	.result(SYNTHESIZED_WIRE_5));


V1V2	b2v_inst7(
	.v1(v1),
	.v2(v2),
	.sel(SYNTHESIZED_WIRE_10));

assign	recv_clk = recv_clk_ALTERA_SYNTHESIZED;
assign	rxd = rx;
assign	clk2 = clk128;
assign	m1 = v1;
assign	m2 = v2;
assign	clk3 = clk320;
assign	tp = clk1;

endmodule

module busmux_0(sel,dataa,datab,result);
/* synthesis black_box */

input sel;
input [15:0] dataa;
input [15:0] datab;
output [15:0] result;

endmodule
