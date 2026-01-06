library ieee;
use ieee.std_logic_1164.all;

entity RCA is
  port (A: in std_logic_vector(3 downto 0);
		  B: in std_logic;
        S: out std_logic_vector(3 downto 0));
end;

architecture arch of RCA is

Component HA is 
	port (A, B: in std_logic;
        S, Cout: out std_logic);
end component;


signal C: std_logic_vector(3 downto 0);


begin 
	HA0: HA port map (A(0), B, S(0), C(0));
  HA1: HA port map (A(1), C(0), S(1), C(1));
  HA2: HA port map (A(2), C(1), S(2), C(2));
  HA3: HA port map (A(3), C(2), S(3), C(3));
end;