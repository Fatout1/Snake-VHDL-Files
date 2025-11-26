library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity vga_time_generator is
    Port (
        pixel_clk : in  STD_LOGIC;
        h_disp : in  STD_LOGIC_VECTOR(11 downto 0);
        h_fporch : in  STD_LOGIC_VECTOR(11 downto 0);
        h_sync : in  STD_LOGIC_VECTOR(11 downto 0);
        h_bporch : in  STD_LOGIC_VECTOR(11 downto 0);
        v_disp : in  STD_LOGIC_VECTOR(11 downto 0);
        v_fporch : in  STD_LOGIC_VECTOR(11 downto 0);
        v_sync : in  STD_LOGIC_VECTOR(11 downto 0);
        v_bporch : in  STD_LOGIC_VECTOR(11 downto 0);
        vga_hs : out STD_LOGIC;
        vga_vs : out STD_LOGIC;
        vga_blank : out STD_LOGIC;
        CounterX : out STD_LOGIC_VECTOR(11 downto 0);
        CounterY : out STD_LOGIC_VECTOR(11 downto 0)
    );
end vga_time_generator;

architecture Behavioral of vga_time_generator is
    signal h_total, v_total : STD_LOGIC_VECTOR(11 downto 0);
    signal h_counter, v_counter : STD_LOGIC_VECTOR(11 downto 0) := (others => '0');
    signal VGA_HS_o, VGA_VS_o : STD_LOGIC := '1';
    signal VGA_BLANK_HS_o, VGA_BLANK_VS_o : STD_LOGIC := '1';
    signal CounterX_i, CounterY_i : STD_LOGIC_VECTOR(11 downto 0) := (others => '0');

begin
       
    h_total <= h_disp + h_fporch + h_sync + h_bporch;
    v_total <= v_disp + v_fporch + v_sync + v_bporch;

    process(pixel_clk)
    begin
        if rising_edge(pixel_clk) then
            if h_counter < h_total - 1 then
                h_counter <= h_counter + 1;
            else
                h_counter <= (others => '0');
            end if;
            case h_counter is
                when ("000000000000") => VGA_BLANK_HS_o <= '0'; VGA_HS_o <= '1';
                when h_fporch => VGA_BLANK_HS_o <= '0'; VGA_HS_o <= '0';
                when h_fporch + h_sync => VGA_BLANK_HS_o <= '0'; VGA_HS_o <= '1';
                when h_fporch + h_sync + h_bporch => VGA_BLANK_HS_o <= '1'; VGA_HS_o <= '1';
                when others => null;
            end case;
            if VGA_BLANK_HS_o = '0' then
                CounterX_i <= (others => '0');
            else
                CounterX_i <= CounterX_i + 1;
            end if;
        end if;
    end process;
    process(VGA_HS_o)
    begin
        if rising_edge(VGA_HS_o) then
            if v_counter < v_total - 1 then
                v_counter <= v_counter + 1;
            else
                v_counter <= (others => '0');
            end if;
            case v_counter is
                when ("000000000000") => VGA_BLANK_VS_o <= '0'; VGA_VS_o <= '1';
                when v_fporch => VGA_BLANK_VS_o <= '0'; VGA_VS_o <= '0';
                when v_fporch + v_sync => VGA_BLANK_VS_o <= '0'; VGA_VS_o <= '1';
                when v_fporch + v_sync + v_bporch => VGA_BLANK_VS_o <= '1'; VGA_VS_o <= '1';
                when others => null;
            end case;
            if VGA_BLANK_VS_o = '0' then
                CounterY_i <= (others => '0');
            else
                CounterY_i <= CounterY_i + 1;
            end if;
        end if;
    end process;
    vga_hs <= VGA_HS_o;
    vga_vs <= VGA_VS_o;
    vga_blank <= VGA_BLANK_HS_o and VGA_BLANK_VS_o;
    CounterX <= CounterX_i;
    CounterY <= CounterY_i;
end Behavioral;