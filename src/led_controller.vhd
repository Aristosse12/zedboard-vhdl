library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity led_controller is
    Port ( 
        clk   : in  STD_LOGIC;                      -- Horloge 100 MHz de la ZedBoard
        sw    : in  STD_LOGIC_VECTOR (7 downto 0);  -- Les 8 interrupteurs
        led   : out STD_LOGIC_VECTOR (7 downto 0)   -- Les 8 LEDs
    );
end led_controller;

architecture Behavioral of led_controller is
    -- Compteur sur 27 bits pour diviser 100 MHz (100 000 000 coups/sec)
    signal compteur : unsigned(26 downto 0) := (others => '0');
    signal blink    : std_logic := '0';
begin

    -- Processus séquentiel : fait clignoter un signal environ 1 fois par seconde
    process(clk)
    begin
        if rising_edge(clk) then
            if compteur = 50_000_000 - 1 then
                compteur <= (others => '0');
                blink    <= not blink;
            else
                compteur <= compteur + 1;
            end if;
        end if;
    end process;

    -- Logique combinatoire :
    -- Les LEDs 0 à 6 suivent directement les interrupteurs 0 à 6
    led(6 downto 0) <= sw(6 downto 0);
    
    -- La LED 7 clignote uniquement si l'interrupteur 7 est activé
    led(7) <= blink and sw(7);

end Behavioral;
