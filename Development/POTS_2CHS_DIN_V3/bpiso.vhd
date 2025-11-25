-- Copyright (C) 1991-2011 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- PROGRAM		"Quartus II 64-Bit"
-- VERSION		"Version 11.0 Build 208 07/03/2011 Service Pack 1 SJ Full Version"
-- CREATED		"Tue Jul 11 13:53:22 2017"

LIBRARY ieee;
USE ieee.std_logic_1164.all; 

LIBRARY work;

ENTITY bpiso IS 
	PORT
	(
		clk :  IN  STD_LOGIC;
		fiber_status :  IN  STD_LOGIC;
		rdy :  IN  STD_LOGIC;
		data1 :  IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
		data2 :  IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
		dr1 :  OUT  STD_LOGIC;
		dr2 :  OUT  STD_LOGIC;
		fsr1 :  OUT  STD_LOGIC;
		fsr2 :  OUT  STD_LOGIC
	);
END bpiso;

ARCHITECTURE bdf_type OF bpiso IS 

COMPONENT piso1
	PORT(lclk : IN STD_LOGIC;
		 rdy : IN STD_LOGIC;
		 datain : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
		 dr : OUT STD_LOGIC;
		 fsr : OUT STD_LOGIC
	);
END COMPONENT;

SIGNAL	SYNTHESIZED_WIRE_0 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_1 :  STD_LOGIC;


BEGIN 



b2v_inst : piso1
PORT MAP(lclk => clk,
		 rdy => rdy,
		 datain => data1,
		 dr => dr1,
		 fsr => SYNTHESIZED_WIRE_1);


b2v_inst1 : piso1
PORT MAP(lclk => clk,
		 rdy => rdy,
		 datain => data2,
		 dr => dr2,
		 fsr => SYNTHESIZED_WIRE_0);


fsr2 <= SYNTHESIZED_WIRE_0 AND fiber_status;


fsr1 <= SYNTHESIZED_WIRE_1 AND fiber_status;


END bdf_type;