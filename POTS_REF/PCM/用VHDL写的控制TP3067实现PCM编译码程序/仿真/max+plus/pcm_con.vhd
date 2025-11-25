--2008 课程设计--
--pcm编解码芯片tp3067控制--

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity pcm_con is
    Port ( clk : in std_logic;  --8.192MHz时钟输入--
	cp_out : out std_logic; --2.045MHz时钟输出--
       pcm_out : out std_logic; --pcm波输出 发送同道--
         to_Dx : in  std_logic; --接3067 编码输出端--
         incode : out std_logic; --8KHz编码帧同步信号--
           incode_en : in std_logic;  --编码允许信号--
     decode_en : in std_logic;  --解码允许信号--
       code_in : in std_logic_vector(7 downto 0)
             ----设定编码帧同步码----
      );
             ----设定解码帧同步码----
end pcm_con;


architecture Behavioral of pcm_con is
signal clk_sys : std_logic;
signal sreg: STD_LOGIC_vector(7 downto 0);
      ----8位移位寄存器----

begin


cp_out <= clk_sys;
PROCESS (clk)
VARIABLE tem : INTEGER RANGE 0 TO 1;
BEGIN
IF (clk'EVENT AND clk = '1') THEN
if tem =1 then
tem := 0;
else
clk_sys <= not clk_sys;
tem := tem + 1;
end if; 
end if;
END PROCESS;



PROCESS (clk_sys)
 VARIABLE tim : INTEGER RANGE 0 TO 255; 
 BEGIN
  IF (clk_sys'EVENT AND clk_sys = '1') THEN
      IF(incode_en = '1') THEN
       IF (tim =255)	THEN
	   tim:=0;
         ELSE
         tim := tim + 1;
       END IF;
     END IF;
IF (incode_en = '1') THEN
   IF (tim=0) THEN
        incode <= '1';
      ELSE
        incode <= '0';
       END IF;
     END IF;
END IF;

IF (tim=0) THEN 
pcm_out <= code_in(7);
elsif (tim=1) THEN 
pcm_out <= code_in(6);
elsif (tim=2) THEN 
pcm_out <= code_in(5);
elsif (tim=3) THEN 
pcm_out <= code_in(4);
elsif (tim=4) THEN 
pcm_out <= code_in(3);
elsif (tim=5) THEN 
pcm_out <= code_in(2);
elsif (tim=6) THEN 
pcm_out <= code_in(1);
elsif (tim=7) THEN 
pcm_out <= code_in(0);
elsif (tim>7 and tim<16) THEN 
pcm_out <= to_Dx;
else
pcm_out <= 'Z';
end if;
 END PROCESS;




end Behavioral;

