library ieee;
use ieee.std_logic_1164.all;

entity TB_SRFF is
end TB_SRFF;

architecture RTL of TB_SRFF is

signal s, r, q, nq : std_logic;

component SRFF is
port(
	S,R   : in std_logic;
	Q, nQ : out std_logic
);
end component;

begin

CUT: SRFF port map (S=>s ,R=>r, Q=>q, nQ=>nq);

test_gen : process
begin
	s <= '1';
	r <= '1';
	wait for 10 ns;
	s <= '0';
	wait for 10 ns;
	s <= '1';
	wait for 10 ns;
	r <= '0';
	wait for 10 ns;
	r <= '1';
	wait for 10 ns;
	s <= '0';
	wait for 5 ns;
   	r <= '0';
	wait for 5 ns;
	r <= '1';
	wait for 5 ns;
	s <= '1';
	wait;
end process;

end RTL;
