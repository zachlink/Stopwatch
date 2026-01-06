library ieee;
use ieee.std_logic_1164.all;

entity FA is
	port(A, B, Cin: in std_logic;
		S, Cout: out std_logic);
end;

architecture arch of FA is
begin 
	S <= A XOR B XOR Cin;
	Cout <= (A AND B) or (Cin and (A XOR B));
end;