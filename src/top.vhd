library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity top is
    port (
        clk  : in  std_logic;
        btnU : in  std_logic;
        btnD : in  std_logic;
        btnL : in  std_logic;
        btnR : in  std_logic;
        seg  : out std_logic_vector(6 downto 0);
        dp   : out std_logic;
        an   : out std_logic_vector(3 downto 0)
    );
end top;

architecture rtl of top is
    constant refresh_divider    : unsigned(16 downto 0) := to_unsigned(100000, 17);
    constant scroll_divider_slow: unsigned(24 downto 0) := to_unsigned(30000000, 25);
    constant scroll_divider_fast: unsigned(24 downto 0) := to_unsigned(12000000, 25);
    constant text_length        : unsigned(4 downto 0) := to_unsigned(20, 5);

    signal refresh_counter : unsigned(16 downto 0) := (others => '0');
    signal scroll_counter  : unsigned(24 downto 0) := (others => '0');
    signal digit           : unsigned(1 downto 0) := (others => '0');
    signal place           : unsigned(1 downto 0) := (others => '0');
    signal offset          : unsigned(4 downto 0) := (others => '0');
    signal index_value     : unsigned(4 downto 0) := (others => '0');
    signal character       : std_logic_vector(7 downto 0) := x"20";
    signal fast_scroll     : std_logic := '0';
    signal left_to_right   : std_logic := '1';
    signal scroll_divider  : unsigned(24 downto 0);
begin
    dp <= '1';
    scroll_divider <= scroll_divider_fast when fast_scroll = '1' else scroll_divider_slow;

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
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            if refresh_counter = refresh_divider - 1 then
                refresh_counter <= (others => '0');
                digit <= digit + 1;
            else
                refresh_counter <= refresh_counter + 1;
            end if;
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            if scroll_counter = scroll_divider - 1 then
                scroll_counter <= (others => '0');
                if left_to_right = '1' then
                    if offset = 0 then
                        offset <= text_length - 1;
                    else
                        offset <= offset - 1;
                    end if;
                else
                    if offset = text_length - 1 then
                        offset <= (others => '0');
                    else
                        offset <= offset + 1;
                    end if;
                end if;
            else
                scroll_counter <= scroll_counter + 1;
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

    process(offset, place)
        variable temp_index : unsigned(4 downto 0);
    begin
        temp_index := offset + resize(place, 5);
        if temp_index >= text_length then
            temp_index := temp_index - text_length;
        end if;
        index_value <= temp_index;
    end process;

    process(index_value)
    begin
        case index_value is
            when "00000" => character <= x"20"; -- " "
            when "00001" => character <= x"20"; -- " "
            when "00010" => character <= x"20"; -- " "
            when "00011" => character <= x"20"; -- " "
            when "00100" => character <= x"4C"; -- "L"
            when "00101" => character <= x"75"; -- "u"
            when "00110" => character <= x"62"; -- "b"
            when "00111" => character <= x"69"; -- "i"
            when "01000" => character <= x"65"; -- "e"
            when "01001" => character <= x"20"; -- " "
            when "01010" => character <= x"43"; -- "C"
            when "01011" => character <= x"6F"; -- "o"
            when "01100" => character <= x"63"; -- "c"
            when "01101" => character <= x"61"; -- "a"
            when "01110" => character <= x"63"; -- "c"
            when "01111" => character <= x"6F"; -- "o"
            when "10000" => character <= x"6C"; -- "l"
            when "10001" => character <= x"65"; -- "e"
            when "10010" => character <= x"20"; -- " "
            when others  => character <= x"20"; -- " "
        end case;
    end process;

    process(character)
    begin
        case character is
            when x"41" | x"61" => seg <= "0001000";
            when x"62"         => seg <= "0000011";
            when x"43" | x"63" => seg <= "1000110";
            when x"45" | x"65" => seg <= "0000110";
            when x"69"         => seg <= "1111001";
            when x"4C" | x"6C" => seg <= "1000111";
            when x"4F" | x"6F" => seg <= "0100011";
            when x"55" | x"75" => seg <= "1100011";
            when x"20"         => seg <= "1111111";
            when others         => seg <= "1111111";
        end case;
    end process;
end rtl;
