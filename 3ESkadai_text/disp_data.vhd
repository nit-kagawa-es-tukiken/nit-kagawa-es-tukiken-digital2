library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity DISP is
port(
	DA, DB, DC, DD : out std_logic_vector(3 downto 0)
);
end DISP;

architecture RTL of DISP is
begin
	DA <= "0011";
	DB <= "0010";
	DC <= "0001";
	DD <= "0000";
end RTL;

