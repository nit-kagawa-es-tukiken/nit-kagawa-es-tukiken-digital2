library ieee;
use ieee.std_logic_1164.all;

entity EX0 is
port(
  A,B,C,D : in std_logic;
  Z       : out std_logic
);
end EX0;

architecture RTL of EX0 is

signal w1, w2, w3, w4 : std_logic;

begin
  w1 <= not B;
  w2 <= not D;
  w3 <= A and w1;
  w4 <= C and w2;
  Z <= w3 or w4;
end RTL;
