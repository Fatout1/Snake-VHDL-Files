library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity snakebody is
    Port (
        VGA_CLK : in std_logic;
        move_clock : in std_logic;
        CounterX : in std_logic_vector(11 downto 0);
        CounterY : in std_logic_vector(11 downto 0);
        start : in std_logic;
        reset : in std_logic;
        sw0, sw1, sw2, sw3 : in std_logic;
        head : out std_logic
    );
end snakebody;

architecture Behavioral of snakebody is

    component direction
        Port (
            VGA_CLK : in std_logic;
            sw0, sw1, sw2, sw3 : in std_logic;
            reset : in std_logic;
            direction : out std_logic_vector(2 downto 0)
        );
    end component;

    signal direction_sig : std_logic_vector(2 downto 0);
    type coord_array is array (0 to 63) of std_logic_vector(11 downto 0);
    signal stackbodyX, stackbodyY : coord_array;
    signal length : integer range 0 to 64 := 1;

begin

    U1: direction
        port map (
            VGA_CLK => VGA_CLK,
            sw0 => sw0,
            sw1 => sw1,
            sw2 => sw2,
            sw3 => sw3,
            reset => reset,
            direction => direction_sig
        );

    process(move_clock)
    begin
        if rising_edge(move_clock) then
            if start = '1' and reset = '0' then
                for i in 63 downto 1 loop
                    if i < length then
                        stackbodyX(i) <= stackbodyX(i - 1);
                        stackbodyY(i) <= stackbodyY(i - 1);
                    end if;
                end loop;

                case direction_sig is
                    when "001" => stackbodyX(0) <= std_logic_vector(unsigned(stackbodyX(0)) + 5); -- right
                    when "010" => stackbodyX(0) <= std_logic_vector(unsigned(stackbodyX(0)) - 5); -- left
                    when "011" => stackbodyY(0) <= std_logic_vector(unsigned(stackbodyY(0)) + 5); -- down
                    when "100" => stackbodyY(0) <= std_logic_vector(unsigned(stackbodyY(0)) - 5); -- up
                    when others => null;
                end case;

            elsif start = '0' or reset = '1' then
                stackbodyX(0) <= to_unsigned(320, 12);
                stackbodyY(0) <= to_unsigned(240, 12);
                for j in 1 to 63 loop
                    stackbodyX(j) <= to_unsigned(510, 12);
                    stackbodyY(j) <= to_unsigned(720, 12);
                end loop;
            end if;
        end if;
    end process;

    process(VGA_CLK)
    begin
        if rising_edge(VGA_CLK) then
            if (unsigned(CounterX) > unsigned(stackbodyX(0)) and
                unsigned(CounterX) < unsigned(stackbodyX(0)) + 5 and
                unsigned(CounterY) > unsigned(stackbodyY(0)) and
                unsigned(CounterY) < unsigned(stackbodyY(0)) + 5) then
                head <= '1';
            else
                head <= '0';
            end if;
        end if;
    end process;

end Behavioral;