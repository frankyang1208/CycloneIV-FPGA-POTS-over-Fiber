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
// CREATED		"Tue Jul 11 13:53:32 2017"

module bpiso(
	clk,
	fiber_status,
	rdy,
	data1,
	data2,
	dr1,
	dr2,
	fsr1,
	fsr2
);


input wire	clk;
input wire	fiber_status;
input wire	rdy;
input wire	[7:0] data1;
input wire	[7:0] data2;
output wire	dr1;
output wire	dr2;
output wire	fsr1;
output wire	fsr2;

wire	SYNTHESIZED_WIRE_0;
wire	SYNTHESIZED_WIRE_1;





piso1	b2v_inst(
	.lclk(clk),
	.rdy(rdy),
	.datain(data1),
	.dr(dr1),
	.fsr(SYNTHESIZED_WIRE_1));


piso1	b2v_inst1(
	.lclk(clk),
	.rdy(rdy),
	.datain(data2),
	.dr(dr2),
	.fsr(SYNTHESIZED_WIRE_0));

assign	fsr2 = SYNTHESIZED_WIRE_0 & fiber_status;

assign	fsr1 = SYNTHESIZED_WIRE_1 & fiber_status;


endmodule
