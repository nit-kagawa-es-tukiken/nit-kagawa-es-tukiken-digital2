library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity TB_SSD_DECODER is
end TB_SSD_DECODER;

architecture RTL of TB_SSD_DECODER is

component SSD_DECODER is
port(
	BIN	: in  std_logic_vector(3 downto 0);
	SSD : out std_logic_vector(6 downto 0)
);
end component;

signal bin : std_logic_vector(3 downto 0);
signal ssd : std_logic_vector(6 downto 0);

begin

	CUT : SSD_DECODER port map (BIN=>bin, SSD=>ssd);

	process
	begin
	  bin<="0000";
	  loop
    	wait for 10 ns;
	   	bin <= bin + "0001";
	  end loop;
	end process;
	
end RTL;


