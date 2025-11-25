--2008 课程设计--
--pcm编解码芯片tp3067控制--

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity pcm_con is
    Port ( clk : in std_logic;  --8.192MHz时钟输入--
	cp_out : out std_logic; --2.045MHz时钟输出--
       pcm_in  : in std_logic;  --pcm波输入 接收通道--
       pcm_out : out std_logic; --pcm波输出 发送同道--
         to_Dx : in  std_logic; --接3067 编码输出端--
         to_Dr : out std_logic; --接3067 解码输入端--
        incode : out std_logic; --8KHz编码帧同步信号--
        decode : out std_logic; --8KHz解码帧同步信号--
     incode_en : in std_logic;  --编码允许信号--
     decode_en : in std_logic;  --解码允许信号--
       code_in : in std_logic_vector(7 downto 0);
                                --设定编码帧同步码--
       code_de : in std_logic_vector(7 downto 0));
                                --设定解码帧同步码--
   --为进一步避免系统误解码,提高抗干扰能力可以增加帧同步码位数--
end pcm_con;


architecture Behavioral of pcm_con is
signal clk_sys : std_logic;    --系统内部时钟信号--
signal sreg: STD_LOGIC_vector(7 downto 0);
                                --8位移位寄存器--

begin

cp_out <= clk_sys;         --2.045MHz时钟信号输出--


PROCESS (clk)           --2.045MHz系统时钟进程--   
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
END PROCESS;               --时钟信号= 1/4 外部时钟--


PROCESS (clk_sys)         --编码进程--
VARIABLE tim : INTEGER RANGE 0 TO 255;  --编码帧同步时钟参量--
 BEGIN
  IF (clk_sys'EVENT AND clk_sys = '1') THEN
      IF(incode_en = '1') THEN
       IF (tim =255)	THEN
	   tim:=0;
         ELSE
         tim := tim + 1;
       END IF;
     END IF;                   --帧同步时钟 = 系统时钟/256--

IF (incode_en = '1') THEN       --编码允许信号控制--
   IF (tim=0) THEN
        incode <= '1';  -- \  --编码同步脉冲输出--
      ELSE                --\
        incode <= '0';       --生成8KHz编码同步脉冲--
       END IF;            --/
     END IF;             --/
END IF;

IF (tim=0) THEN         --根据内部时钟参量 生成串行的帧同步码--
pcm_out <= code_in(7);              --↓--
elsif (tim=1) THEN                  --↓--
pcm_out <= code_in(6);              --↓--
elsif (tim=2) THEN                  --↓--
pcm_out <= code_in(5);              --↓--
elsif (tim=3) THEN                  --↓--
pcm_out <= code_in(4);              --↓--
elsif (tim=4) THEN                  --↓--
pcm_out <= code_in(3);              --↓--
elsif (tim=5) THEN                  --↓--
pcm_out <= code_in(2);              --↓--
elsif (tim=6) THEN                  --↓--
pcm_out <= code_in(1);              --↓--
elsif (tim=7) THEN                  --↓--
pcm_out <= code_in(0);          --帧同步码结束--
elsif (tim>7 and tim<16) THEN 
pcm_out <= to_Dx;          --根据内部时钟参量 发送八位pcm码--
else
pcm_out <= 'Z';         -- 其他时隙输出为高阻状态(☆可能会应响调制)--
end if;
 END PROCESS;


PROCESS (clk_sys)                       --解码进程--
VARIABLE cnt : INTEGER RANGE 0 TO 8;  --解码时序参量--
begin
if (clk_sys'event and clk_sys='1') then
if decode_en ='1' then              --解码允许信号控制--
sreg(7 downto 1)<=sreg(6 downto 0);  --移位寄存器描述--
sreg(0)<=pcm_in;        --通过移位寄存器把串行pcm码转换成并行码--
end if;           

if (cnt<8) then 
cnt:=cnt + 1;                   --解码时序参量自增--
else                      --只输出8位防止信道噪声被误解码--
cnt := 8;                  --输出8位pcm码后解码时序停止--
end if;

if (sreg = code_de) then       --检测帧同步码--
decode <= '1';          --检测到帧同步码时输出帧同步脉冲--
cnt:=0;
 else
 decode <= '0';
end if;
end if;

if (cnt>7) then 
to_Dr <= 'Z';             --解码时序到来前输出高阻--
else
to_Dr <= pcm_in;       --在解码时序中输出pcm波到解码芯片--
end if; 
END PROCESS;


end Behavioral;



