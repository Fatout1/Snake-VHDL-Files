library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity generate_apple is
    Port (
        VGA_CLK : in std_logic;
        posX : out integer;
        posY : out integer
    );
end generate_apple;

architecture Behavioral of generate_apple is
    signal X : integer := 90; -- Initial position of apple in x
    signal Y : integer := 90; -- Initial position of apple in y
begin

    -- For x position of apple
    process(VGA_CLK)
    begin
        if rising_edge(VGA_CLK) then
            X <= X + 5;
            if X < 20 then
                posX <= X * 64;
            elsif X >= 20 and X <= 91 then
                posX <= X * 7;
            else
                posX <= 580;
            end if;
        end if;
    end process;

    -- For y position of apple
    process(VGA_CLK)
    begin
        if rising_edge(VGA_CLK) then
            Y <= Y + 3;
            if Y < 20 then
                posY <= Y * 42;
            elsif Y >= 20 and Y <= 91 then
                posY <= Y * 5;
            else
                posY <= 440;
            end if;
        end if;
    end process;

end Behavioral;