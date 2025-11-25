library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;

entity ywjc is
port (din: in std_logic_vector (7 downto 0);
s: in std_logic_vector (2 downto 0);
clk, enb: in std_logic;
dout: out std_logic_vector (7 downto 0));
end ywjc;
architecture behav of ywjc is
signal i:std_ulogic;
begin
process (clk)
variable sc:integer;
begin 
if (clk'event and clk='1') then
if (enb='0') then
dout<=din;
else 
sc:=conv_integer(s);
for i in din'range loop
if (sc+i<=din'left) then
dout (sc+1) <=din (i);
else
dout (sc+i-din'left) <=din (i);
end if;
end loop;
end if;
end if;
end process;
end behav;
