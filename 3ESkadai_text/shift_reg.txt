library ieee;
use ieee.std_logic_1164.all;

entity SHIFT_REG is
port(
	CLK  	: in std_logic;
	nRST	: in std_logic;
	SR  	: out std_logic_vector(3 downto 0)
);
end SHIFT_REG;

architecture RTL of SHIFT_REG is

signal reg : std_logic_vector(3 downto 0) := "1110"; --initial value

begin

	SR <= reg;

	process(CLK, nRST)
	begin
		if nRST = '0' then
			reg <= "1110";
		elsif CLK'event and CLK='1' then
			reg(3) <= reg(2);
			reg(2) <= reg(1);
			reg(1) <= reg(0);
			reg(0) <= reg(3);
		end if;
	end process;

end RTL;
