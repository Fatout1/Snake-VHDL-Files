library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity heartbeat is
    Port (
        VGA_CLK : in std_logic;
        reset : in std_logic;
        pulse : out std_logic
    );
end heartbeat;

architecture Behavioral of heartbeat is
    constant WIDTH : integer := 8;
    signal count   : unsigned(WIDTH-1 downto 0) := (others => '0');
begin

    pulse <= '1' when count = (others => '1') else '0';

    process(VGA_CLK)
    begin
        if rising_edge(VGA_CLK) then
            if reset = '1' then
                count <= (others => '0');
            else
                count <= count + 1;
            end if;
        end if;
    end process;

end Behavioral;