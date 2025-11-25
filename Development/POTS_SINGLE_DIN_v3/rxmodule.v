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
// CREATED		"Tue Jul 18 13:43:28 2017"

module rxmodule(
	status,
	clk2m,
	clk320,
	clk128,
	rx,
	clk8k,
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
input wire	clk8k;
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
wire	[1:0] ch2_shk_new;
wire	clk1;
wire	clk2;
wire	clk3;
wire	done;
wire	[1:0] dr_old;
wire	[1:0] fsr_old;
wire	recv_clk_ALTERA_SYNTHESIZED;
wire	sender_new;
wire	t1;
wire	SYNTHESIZED_WIRE_0;
wire	SYNTHESIZED_WIRE_1;
wire	SYNTHESIZED_WIRE_2;
wire	SYNTHESIZED_WIRE_3;
wire	SYNTHESIZED_WIRE_4;
wire	[1:0] SYNTHESIZED_WIRE_5;
wire	[1:0] SYNTHESIZED_WIRE_6;
wire	[1:0] SYNTHESIZED_WIRE_7;
wire	[1:0] SYNTHESIZED_WIRE_8;
wire	SYNTHESIZED_WIRE_9;
wire	SYNTHESIZED_WIRE_10;
wire	[15:0] SYNTHESIZED_WIRE_11;
wire	SYNTHESIZED_WIRE_12;
wire	[15:0] SYNTHESIZED_WIRE_13;
wire	SYNTHESIZED_WIRE_14;
wire	[7:0] SYNTHESIZED_WIRE_15;
wire	[7:0] SYNTHESIZED_WIRE_16;
wire	SYNTHESIZED_WIRE_17;
wire	SYNTHESIZED_WIRE_18;

assign	m1 = SYNTHESIZED_WIRE_2;
assign	m2 = SYNTHESIZED_WIRE_0;




rxsel	b2v_inst(
	.v2(SYNTHESIZED_WIRE_0),
	.sender_new(sender_new),
	.io_new(SYNTHESIZED_WIRE_1),
	.v1(SYNTHESIZED_WIRE_2),
	.sender_old(SYNTHESIZED_WIRE_3),
	.io_old(SYNTHESIZED_WIRE_4),
	.ch1_shk_new(ch1_shk_new),
	.ch1_shk_old(SYNTHESIZED_WIRE_5),
	.ch2_shk_new(ch2_shk_new),
	.ch2_shk_old(SYNTHESIZED_WIRE_6),
	.dr_new(SYNTHESIZED_WIRE_7),
	.dr_old(dr_old),
	.fsr_new(SYNTHESIZED_WIRE_8),
	.fsr_old(fsr_old),
	.sender(sender),
	.io(SYNTHESIZED_WIRE_17),
	.dr(dr),
	.fsr(fsr),
	.rx_ch1_shk(rx_ch1_shk),
	.rx_ch2_shk(rx_ch2_shk));


bitsync_low	b2v_inst1(
	.code_in(rx),
	.clk_high(clk2),
	.clk(recv_clk_ALTERA_SYNTHESIZED));


receiver	b2v_inst12(
	.rx(rx),
	.s(status),
	.clk(clk1),
	.ready(SYNTHESIZED_WIRE_9),
	
	.sender(sender_new),
	.v2(SYNTHESIZED_WIRE_0),
	.io(SYNTHESIZED_WIRE_1),
	.data(SYNTHESIZED_WIRE_11),
	.shk1(ch1_shk_new),
	.shk2(ch2_shk_new));


fifo2	b2v_inst13(
	.wrreq(SYNTHESIZED_WIRE_9),
	.wrclk(clk1),
	.rdreq(SYNTHESIZED_WIRE_10),
	.rdclk(clk2m),
	.data(SYNTHESIZED_WIRE_11),
	.rdempty(SYNTHESIZED_WIRE_14),
	.q(SYNTHESIZED_WIRE_13));


piso	b2v_inst14(
	.valid(SYNTHESIZED_WIRE_12),
	.status(status),
	.clk2m(clk2m),
	.data(SYNTHESIZED_WIRE_13),
	.rdreq(SYNTHESIZED_WIRE_10),
	.dr(SYNTHESIZED_WIRE_7),
	.fsr(SYNTHESIZED_WIRE_8));

assign	SYNTHESIZED_WIRE_12 =  ~SYNTHESIZED_WIRE_14;


recv_4heads	b2v_inst18(
	.s(status),
	.rx(rx),
	.clk(recv_clk_ALTERA_SYNTHESIZED),
	
	.sender(SYNTHESIZED_WIRE_3),
	.io(SYNTHESIZED_WIRE_4),
	.v1(SYNTHESIZED_WIRE_2),
	
	.data0(SYNTHESIZED_WIRE_15),
	.data1(SYNTHESIZED_WIRE_16),
	.shk1(SYNTHESIZED_WIRE_5),
	.shk2(SYNTHESIZED_WIRE_6));


bpiso	b2v_inst2(
	.clk(recv_clk_ALTERA_SYNTHESIZED),
	.fiber_status(status),
	
	.data1(SYNTHESIZED_WIRE_15),
	.data2(SYNTHESIZED_WIRE_16),
	.dr1(dr_old[0]),
	.dr2(dr_old[1]),
	.fsr1(fsr_old[0]),
	.fsr2(fsr_old[1]));


relay	b2v_inst20(
	.ioin(SYNTHESIZED_WIRE_17),
	.conn(status),
	.clk(SYNTHESIZED_WIRE_18),
	.ioout(io));


div128	b2v_inst21(
	.clk_in(clk8k),
	.div128(SYNTHESIZED_WIRE_18));


bitsync	b2v_inst6(
	.code_in(rx),
	.clk_high(clk3),
	.clk(clk1));

assign	recv_clk = recv_clk_ALTERA_SYNTHESIZED;
assign	clk2 = clk128;
assign	clk3 = clk320;
assign	tp = t1;

endmodule
