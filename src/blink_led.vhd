library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity blink_led is
    Port (
        clk : in  STD_LOGIC;
        led : out STD_LOGIC
    );
end blink_led;

architecture Behavioral of blink_led is

    signal count : UNSIGNED(25 downto 0) := (others => '0');
    signal led_reg : STD_LOGIC := '0';

begin

    process(clk)
    begin

        if rising_edge(clk) then

            if count = 49999999 then

                count <= (others => '0');
                led_reg <= not led_reg;

            else

                count <= count + 1;

            end if;

        end if;

    end process;

    led <= led_reg;

end Behavioral;