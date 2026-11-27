library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity TB_EX0 is
end TB_EX0;

architecture RTL of TB_EX0 is

signal a,b,c,d,z : std_logic;

component EX0 is port(
  A,B,C,D : in std_logic;
  Z       : out std_logic);
end component;

signal t : std_logic_vector(3 downto 0);

begin

CUT: EX0 port map (A=>a,B=>b,C=>c,D=>d,Z=>z);

a<=t(0); b<=t(1); c<=t(2); d <=t(3);

test_gen : process
begin
  t <="0000";
  loop
    wait for 10 ns;
      t <=t + "0001";
  end loop;

end process;

end RTL;
