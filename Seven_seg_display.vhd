library ieee;
use ieee.std_logic_1164.all;

entity seven_segment_display is
    port (
        A, B, C, D: in std_logic;
        A_out, B_out, C_out, D_out, E, F, G: out std_logic
    );
end;

architecture dataflow of seven_segment_display is
begin

    A_out <= (B and (not C) and (not D)) or ((not A) and (not B) and (not C) and D);

    B_out <= (B and (not C) and D) or (B and C and (not D));

    C_out <= (not A) and (not B) and C and (not D);

    D_out <= (B and (not C) and (not D)) or (B and D and C) or ((not A) and (not B) and (not C) and D);

    E <= D or (B and (not C));

    F <= ((not A) and (not B) and D) or ((not B) and C) or (C and D);

    G <= ((not A) and (not B) and (not C)) or (B and C and D);

end;