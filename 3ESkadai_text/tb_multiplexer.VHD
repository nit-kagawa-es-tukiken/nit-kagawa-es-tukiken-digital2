library ieee;
use ieee.std_logic_1164.all;

entity TB_MULTIPLEXER is
end TB_MULTIPLEXER;

architecture RTL of TB_MULTIPLEXER is

component MULTIPLEXER is
port(
	INA : in std_logic_vector(3 downto 0);
	INB : in std_logic_vector(3 downto 0);
	INC	: in std_logic_vector(3 downto 0);
	IND : in std_logic_vector(3 downto 0);
	SEL	: in std_logic_vector(3 downto 0);
	DOUT : out std_logic_vector(3 downto 0)
);
end component;

signal a  : std_logic_vector(3 downto 0);
signal b  : std_logic_vector(3 downto 0);
signal c  : std_logic_vector(3 downto 0);
signal d  : std_logic_vector(3 downto 0);
signal s  : std_logic_vector(3 downto 0);
signal o  : std_logic_vector(3 downto 0);

begin

	CUT : MULTIPLEXER port map (INA=>a, INB=>b, INC=>c, IND=>d, SEL=>s, DOUT=>o);

	a <= "0001";
	b <= "0010";
	c <= "0011";
	d <= "0100";

	process
	begin
		loop
			s <= "1110";
			wait for 20 ns;
			s <= "1101";
			wait for 20 ns;
			s <= "1011";
			wait for 20 ns;
			s <= "0111";
			wait for 20 ns;
			s <= "1010";
			wait for 20 ns;
		end loop;
	end process;

end RTL;

