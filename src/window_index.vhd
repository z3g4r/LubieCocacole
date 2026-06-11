library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity window_index is
    generic (
        text_length : natural := 20
    );
    port (
        offset      : in  unsigned(4 downto 0);
        place       : in  unsigned(1 downto 0);
        index_value : out unsigned(4 downto 0)
    );
end window_index;

architecture rtl of window_index is
    constant length_value : unsigned(4 downto 0) := to_unsigned(text_length, 5);
begin
    process(offset, place)
        variable temp_index : unsigned(4 downto 0);
    begin
        temp_index := offset + resize(place, 5);
        if temp_index >= length_value then
            temp_index := temp_index - length_value;
        end if;
        index_value <= temp_index;
    end process;
end rtl;
