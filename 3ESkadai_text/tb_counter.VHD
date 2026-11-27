library ieee;
use ieee.std_logic_1164.all;

entity TB_COUNTER is
end TB_COUNTER;

architecture RTL of TB_COUNTER is

component COUNTER is
port(
   	CLK	: in std_logic; 
   	nRST	: in std_logic;
	COUNT	: out std_logic_vector(3 downto 0);
	CO		: out std_logic
);
end component;


signal clk 	: std_logic;
signal nrst	: std_logic;
signal count: std_logic_vector(3 downto 0);
signal co: std_logic;

begin

	CUT : COUNTER port map (CLK=>clk, nRST=>nrst, COUNT=>count, CO=>co); -- For Circuit Under Test
	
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


