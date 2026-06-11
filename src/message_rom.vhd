library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity message_rom is
    port (
        index_value : in  unsigned(4 downto 0);
        character   : out std_logic_vector(7 downto 0)
    );
end message_rom;

architecture rtl of message_rom is
begin
    process(index_value)
    begin
        case index_value is
            when "00000" => character <= x"20";
            when "00001" => character <= x"20";
            when "00010" => character <= x"20";
            when "00011" => character <= x"20";
            when "00100" => character <= x"4C";
            when "00101" => character <= x"75";
            when "00110" => character <= x"62";
            when "00111" => character <= x"69";
            when "01000" => character <= x"65";
            when "01001" => character <= x"20";
            when "01010" => character <= x"43";
            when "01011" => character <= x"6F";
            when "01100" => character <= x"63";
            when "01101" => character <= x"61";
            when "01110" => character <= x"63";
            when "01111" => character <= x"6F";
            when "10000" => character <= x"6C";
            when "10001" => character <= x"65";
            when "10010" => character <= x"20";
            when others  => character <= x"20";
        end case;
    end process;
end rtl;
