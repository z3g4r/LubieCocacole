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
    signal offset      : unsigned(4 downto 0);
    signal place       : unsigned(1 downto 0);
    signal index_value : unsigned(4 downto 0);
    signal character   : std_logic_vector(7 downto 0);
begin
    dp <= '1';

    scroll_unit: entity work.scroll_controller
        generic map (
            text_length => 20,
            slow_divider => 28000000,
            fast_divider => 8000000
        )
        port map (
            clk => clk,
            btnU => btnU,
            btnD => btnD,
            btnL => btnL,
            btnR => btnR,
            offset => offset
        );

    display_unit: entity work.display_mux
        generic map (
            refresh_divider => 100000
        )
        port map (
            clk => clk,
            an => an,
            place => place
        );

    window_unit: entity work.window_index
        generic map (
            text_length => 20
        )
        port map (
            offset => offset,
            place => place,
            index_value => index_value
        );

    message_unit: entity work.message_rom
        port map (
            index_value => index_value,
            character => character
        );

    decoder_unit: entity work.sevenseg_decoder
        port map (
            character => character,
            seg => seg
        );
end rtl;
