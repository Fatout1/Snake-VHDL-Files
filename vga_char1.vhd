library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity vga_char1 is
    Port (
        counterX : in  std_logic_vector(11 downto 0);
        counterY : in  std_logic_vector(11 downto 0);
        baseX : in  std_logic_vector(11 downto 0);
        baseY : in  std_logic_vector(11 downto 0);
        vga_r : out std_logic_vector(9 downto 0);
        vga_g : out std_logic_vector(9 downto 0);
        vga_b : out std_logic_vector(9 downto 0)
    );
end vga_char1;

architecture Behavioral of vga_char1 is
    signal inBox : std_logic;
begin

    process(counterX, counterY, baseX, baseY)
        variable x : unsigned(11 downto 0);
        variable y : unsigned(11 downto 0);
        variable bX : unsigned(11 downto 0);
        variable bY : unsigned(11 downto 0);
    begin
        x := unsigned(counterX);
        y := unsigned(counterY);
        bX := unsigned(baseX);
        bY := unsigned(baseY);

        if (x > bX and x < bX + 10 and y > bY and y < bY + 200) then
            inBox <= '1';
        else
            inBox <= '0';
        end if;
    end process;

    vga_r <= (others => inBox);
    vga_g <= (others => inBox);
    vga_b <= (others => inBox);

end Behavioral;