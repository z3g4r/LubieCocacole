library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity scroll_controller is
    generic (
        text_length  : natural := 20;
        slow_divider : natural := 28000000;
        fast_divider : natural := 8000000
    );
    port (
        clk    : in  std_logic;
        btnU   : in  std_logic;
        btnD   : in  std_logic;
        btnL   : in  std_logic;
        btnR   : in  std_logic;
        offset : out unsigned(4 downto 0)
    );
end scroll_controller;

architecture rtl of scroll_controller is
    constant slow_value : unsigned(24 downto 0) := to_unsigned(slow_divider, 25);
    constant fast_value : unsigned(24 downto 0) := to_unsigned(fast_divider, 25);
    constant last_index : unsigned(4 downto 0) := to_unsigned(text_length - 1, 5);

    signal scroll_counter : unsigned(24 downto 0) := (others => '0');
    signal offset_reg     : unsigned(4 downto 0) := (others => '0');
    signal fast_scroll    : std_logic := '0';
    signal left_to_right  : std_logic := '1';
    signal divider        : unsigned(24 downto 0);
begin
    offset <= offset_reg;
    divider <= fast_value when fast_scroll = '1' else slow_value;

    process(clk)
    begin
        if rising_edge(clk) then
            if btnU = '1' then
                fast_scroll <= '1';
            elsif btnD = '1' then
                fast_scroll <= '0';
            end if;

            if btnR = '1' then
                left_to_right <= '1';
            elsif btnL = '1' then
                left_to_right <= '0';
            end if;

            if scroll_counter = divider - 1 then
                scroll_counter <= (others => '0');
                if left_to_right = '1' then
                    if offset_reg = 0 then
                        offset_reg <= last_index;
                    else
                        offset_reg <= offset_reg - 1;
                    end if;
                else
                    if offset_reg = last_index then
                        offset_reg <= (others => '0');
                    else
                        offset_reg <= offset_reg + 1;
                    end if;
                end if;
            else
                scroll_counter <= scroll_counter + 1;
            end if;
        end if;
    end process;
end rtl;
