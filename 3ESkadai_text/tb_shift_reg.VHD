library ieee;
use ieee.std_logic_1164.all;

entity TB_SHIFT_REG is
end TB_SHIFT_REG;

architecture RTL of TB_SHIFT_REG is

component SHIFT_REG is
port(
	CLK 	: in std_logic;
	nRST	: in std_logic;
	SR  	: out std_logic_vector(3 downto 0)
);
end component;

signal clk 	: std_logic;
signal nrst	: std_logic;
signal sr  	: std_logic_vector(3 downto 0);

begin

	CUT : SHIFT_REG port map (CLK=>clk, nRST=>nrst, SR=>sr); -- For Circuit Under Test
	
	clock: process
	begin
		clk <= '0';
		loop
			wait for 20 ns;
			clk <= '1';
			wait for 20 ns;
			clk <= '0';
		end loop;
	end process;

	reset : process
	begin
		nrst <= '1';
		wait for 25 ns;
		nrst <= '0';
		wait for 85 ns;
		nrst <= '1';
		wait;
	end process;

end RTL;


