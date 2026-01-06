library ieee;
use ieee.std_logic_1164.all;

entity stopwatch is
    generic (n: integer := 4);
    port (start, reset, clk_in: in  std_logic;
          clk_out: buffer std_logic;
          Data_out1, Data_out2: buffer std_logic_vector(n-1 downto 0);
          A1, A2, B1, B2, C1, C2, D1, D2, E1, E2, F1, F2, G1, G2 : out std_logic);
end stopwatch;

architecture arch of stopwatch is

    component clock_divider is
        port (clk_old: in  std_logic;
              clk_new: out std_logic);
    end component;
 
    component RCA is
        port (A: in  std_logic_vector(3 downto 0);
              B: in  std_logic;
              S: out std_logic_vector(3 downto 0));
    end component;
 
    component mux2to1 is
        port (A, B: in  std_logic_vector(3 downto 0);
              S: in  std_logic;
              F: out std_logic_vector(3 downto 0));
    end component;
 
    component seven_segment_display is
        port (A, B, C, D: in  std_logic;
              A_out, B_out, C_out, D_out, E, F, G: out std_logic);
    end component;

    ----- internal signals -----
    signal inc1, inc2: std_logic_vector(3 downto 0);  -- RCA outputs (digit + 1)
    signal next1, next2: std_logic_vector(3 downto 0);  -- mux outputs
    signal carry_low: std_logic;  -- carry from ones digit (0–9)
    signal carry_high: std_logic;  -- carry / wrap for tens digit (0–5)

begin


    ----- clock divider -----
    CD: clock_divider
        port map (clk_old => clk_in,
						clk_new => clk_out);

    ----- incremental logic -----
    RCA1: RCA
        port map (A => Data_out1(3 downto 0),
						B => '1',
						S => inc1);

    RCA2: RCA
        port map (A => Data_out2(3 downto 0),
						B => '1',
						S => inc2);

    -- ones digit carry when Data_out2 = 9 (1001)
    carry_low  <= '1' when Data_out2(3 downto 0) = "1001" else '0';

    -- tens digit wraps to 0 when it is 5 and ones digit rolls over
    carry_high <= '1' when (Data_out1(3 downto 0) = "0101" and carry_low = '1') else '0';

	 ----- 1st digit increment or not ----- 
    Mux2: mux2to1
        port map (A => inc2,               -- increment
						B => (others => '0'),    -- 0 when carry_low = '1'
						S => carry_low,
						F => next2);

    ----- 2nd digit increment or not ------
    Mux1: mux2to1
        port map (A => inc1,               -- increment
						B => (others => '0'),    -- 0 when carry_high = '1'
						S => carry_high,
						F => next1);


    ----- Seven segment display drivers -----
    D1_disp: seven_segment_display
    port map (A      => Data_out1(3),  -- MSB
				  B      => Data_out1(2),
				  C      => Data_out1(1),
				  D      => Data_out1(0),  -- LSB
				  A_out  => A1,
				  B_out  => B1,
				  C_out  => C1,
				  D_out  => D1,
				  E      => E1,
				  F      => F1,
				  G      => G1);

D2_disp: seven_segment_display
    port map (A      => Data_out2(3),  -- MSB
				  B      => Data_out2(2),
				  C      => Data_out2(1),
				  D      => Data_out2(0),  -- LSB
				  A_out  => A2,
				  B_out  => B2,
				  C_out  => C2,
				  D_out  => D2,
				  E      => E2,
				  F      => F2,
				  G      => G2);

-------------clock dataflow-----------------------
    process (clk_out)
    begin
        if rising_edge(clk_out) then
            if reset = '1' then
                Data_out1 <= (others => '0');
                Data_out2 <= (others => '0');

            elsif start = '1' then
                -- increment by 1
                Data_out2 <= next2;

                -- change 1st digit when 2nd equals 10
                if carry_low = '1' then
                    Data_out1 <= next1;
                end if;
            end if;
        end if;
    end process;

end arch;