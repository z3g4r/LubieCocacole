library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity display_mux is
    generic (
        refresh_divider : natural := 100000
    );
    port (
        clk   : in  std_logic;
        an    : out std_logic_vector(3 downto 0);
        place : out unsigned(1 downto 0)
    );
end display_mux;

architecture rtl of display_mux is
    constant refresh_value : unsigned(16 downto 0) := to_unsigned(refresh_divider, 17);
    signal refresh_counter : unsigned(16 downto 0) := (others => '0');
    signal digit           : unsigned(1 downto 0) := (others => '0');
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if refresh_counter = refresh_value - 1 then
                refresh_counter <= (others => '0');
                digit <= digit + 1;
            else
                refresh_counter <= refresh_counter + 1;
            end if;
        end if;
    end process;

    process(digit)
    begin
        case digit is
            when "00" =>
                an <= "1110";
                place <= "11";
            when "01" =>
                an <= "1101";
                place <= "10";
            when "10" =>
                an <= "1011";
                place <= "01";
            when others =>
                an <= "0111";
                place <= "00";
        end case;
    end process;
end rtl;
