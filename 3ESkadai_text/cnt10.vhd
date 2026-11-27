library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity CNT10 is
port(
   	CLK	: in std_logic; 
   	nRST	: in std_logic;
	CNT	: out std_logic_vector(3 downto 0);
	CO		: out std_logic
);
end CNT10;

architecture RTL of CNT10 is

signal cnt_tmp : std_logic_vector(3 downto 0) := "0000";

begin

CNT <= cnt_tmp;

process(nRST, CLK)
begin
	if nRST = '0' then
		CO <= '0';
		cnt_tmp <= "0000";
	elsif CLK'event and CLK = '1' then
		if cnt_tmp < "1001" then
			cnt_tmp <= cnt_tmp + "0001";
			CO <= '0';
		else
			cnt_tmp <= "0000";
			CO <= '1';
		end if;
	end if;
end process;

end RTL;
