library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;
--------------------------------------
entity bincounter is
    port(
		CLK : in std_logic;
        nRST: in std_logic;
        LED : out std_logic_vector(7 downto 0)
);
end bincounter;

architecture RTL of bincounter is
signal DD : std_logic_vector (31 downto 0);
begin
	process (CLK, nRST)
	begin
		if(nRST='0') then DD <= X"00000000";
		elsif CLK'event and CLK='1' then
			if(DD < X"FFFFFFFF") then 
				DD <= DD + 1;
			else
				DD <= X"00000000";
			end if;
		end if;
	end process;
	LED <= not DD(31 downto 24 );
end RTL;
