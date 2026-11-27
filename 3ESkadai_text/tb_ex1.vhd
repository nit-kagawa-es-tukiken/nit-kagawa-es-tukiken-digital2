library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity TB_EX1 is
end TB_EX1;

architecture RTL of TB_EX1 is

signal a,b,c,d,z : std_logic;

component EX1 is port(
  A,B,C,D : in std_logic;
  Z       : out std_logic);
end component;

signal t : std_logic_vector(3 downto 0);

begin

CUT: EX1 port map (A=>a,B=>b,C=>c,D=>d,Z=>z);

test_gen : process
begin

-- wave description here








-- end

end process;

end RTL;
