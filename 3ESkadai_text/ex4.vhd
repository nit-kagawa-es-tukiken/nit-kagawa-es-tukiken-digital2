library ieee;
use ieee.std_logic_1164.all;

entity MULTIPLEXER is
port(
	INA : in std_logic_vector(3 downto 0);
	INB : in std_logic_vector(3 downto 0);
	INC	: in std_logic_vector(3 downto 0);
	IND : in std_logic_vector(3 downto 0);
	SEL	: in std_logic_vector(3 downto 0);
	DOUT : out std_logic_vector(3 downto 0)
)
;
end MULTIPLEXER;

architecture RTL of MULTIPLEXER is
begin

with SEL select
	DOUT <= INA when "1110",
      	    INB when "1101",
            INC when "1011",
            IND when "0111",
            "1110"when others;

end RTL;
