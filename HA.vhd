library ieee;
use ieee.std_logic_1164.all;

entity HA is
	port(A, B: in std_logic;
		S, Cout: out std_logic);
		
end;

architecture arch of HA is
begin
	S <= A XOR B;
	Cout <= A AND B;
end;