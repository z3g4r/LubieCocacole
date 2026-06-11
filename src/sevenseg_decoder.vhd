library ieee;
use ieee.std_logic_1164.all;

entity sevenseg_decoder is
    port (
        character : in  std_logic_vector(7 downto 0);
        seg       : out std_logic_vector(6 downto 0)
    );
end sevenseg_decoder;

architecture rtl of sevenseg_decoder is
begin
    process(character)
    begin
        case character is
            when x"4C" => seg <= "1000111";
            when x"75" => seg <= "1100011";
            when x"62" => seg <= "0000011";
            when x"69" => seg <= "1111011";
            when x"65" => seg <= "0000110";
            when x"43" => seg <= "1000110";
            when x"6F" => seg <= "0100011";
            when x"63" => seg <= "0100111";
            when x"61" => seg <= "0001000";
            when x"6C" => seg <= "1001111";
            when others => seg <= "1111111";
        end case;
    end process;
end rtl;
