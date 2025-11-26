library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tick_clock is
    Port (
        CLOCK_50 : in  std_logic;
        move_clock : out std_logic
    );
end tick_clock;

architecture Behavioral of tick_clock is
    signal count : unsigned(21 downto 0) := (others => '0');
    signal move_clk_i : std_logic := '0';
begin

    process(CLOCK_50)
    begin
        if rising_edge(CLOCK_50) then
            if count = to_unsigned(1777777, 22) then
                move_clk_i <= not move_clk_i;
                count <= (others => '0');
            else
                count <= count + 1;
            end if;
        end if;
    end process;

    move_clock <= move_clk_i;

end Behavioral;