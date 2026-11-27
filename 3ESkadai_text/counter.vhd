library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity COUNTER is
port(
   	CLK	: in std_logic; 
   	nRST	: in std_logic;
	COUNT	: out std_logic_vector(3 downto 0);
	CO		: out std_logic
);
end COUNTER;

architecture RTL of COUNTER is

--constant CNT_PERIOD : std_logic_vector(25 downto 0) := "1011111010111100000111111"; -- for 25MHz
constant CNT_PERIOD : std_logic_vector(3 downto 0) := "1001"; 
signal cnt : std_logic_vector(3 downto 0) := "0000";

begin

COUNT <= cnt;

process(nRST, CLK)
begin
	if nRST = '0' then
		CO <= '0';
		cnt <= "0000";
	elsif CLK'event and CLK = '1' then
		if cnt < CNT_PERIOD then
			cnt <= cnt + "0001";
			CO <= '0';
		else
			cnt <= "0000";
			CO <= '1';
		end if;
	end if;
end process;

end RTL;
