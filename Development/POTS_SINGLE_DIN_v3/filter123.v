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
// CREATED		"Tue Jul 18 13:40:38 2017"

module filter123(
	clk,
	d,
	o
);


input wire	clk;
input wire	d;
output reg	o;

reg	DFF_inst;
reg	DFF_inst17;
reg	DFF_inst10;
reg	DFF_inst11;
reg	DFF_inst12;
reg	DFF_inst13;
reg	DFF_inst14;
reg	DFF_inst15;
reg	DFF_inst9;
reg	DFF_inst1;
reg	DFF_inst2;
reg	DFF_inst3;
reg	DFF_inst4;
reg	DFF_inst5;
reg	DFF_inst6;
reg	DFF_inst7;
reg	DFF_inst8;





always@(posedge clk)
begin
	begin
	DFF_inst <= d;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst1 <= DFF_inst;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst10 <= DFF_inst17;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst11 <= DFF_inst10;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst12 <= DFF_inst11;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst13 <= DFF_inst12;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst14 <= DFF_inst13;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst15 <= DFF_inst14;
	end
end


always@(posedge clk)
begin
	begin
	o <= DFF_inst15;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst17 <= DFF_inst9;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst2 <= DFF_inst1;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst3 <= DFF_inst2;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst4 <= DFF_inst3;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst5 <= DFF_inst4;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst6 <= DFF_inst5;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst7 <= DFF_inst6;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst8 <= DFF_inst7;
	end
end


always@(posedge clk)
begin
	begin
	DFF_inst9 <= DFF_inst8;
	end
end


endmodule
