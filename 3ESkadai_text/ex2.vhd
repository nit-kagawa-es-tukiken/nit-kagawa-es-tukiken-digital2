library ieee;
use ieee.std_logic_1164.all;

entity EX2 is
port(
	S,R   : in std_logic;
	Q, nQ : out std_logic
);
end EX2;

architecture RTL of EX2 is

signal qq : std_logic := '0';

begin

	Q <= qq;
	nQ <= not qq;

	qq <= '0' when R='0' else
	      '1' when S='0' else
		    qq;

-- process(S, R)
--	begin
--		if R = '0' then qq <= '0';
--		elsif S = '0' then qq <= '1';
--		end if;
--	end process;

end RTL;
