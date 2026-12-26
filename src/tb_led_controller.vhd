library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- 1. Un Testbench a toujours une entité VIDE (aucune entrée ni sortie vers l'extérieur)
entity tb_led_controller is
end tb_led_controller;

architecture Behavioral of tb_led_controller is

    -- 2. Déclaration du composant que l'on veut tester (copie exacte de son entity)
    component led_controller is
        Port ( 
            clk   : in  STD_LOGIC;
            sw    : in  STD_LOGIC_VECTOR (7 downto 0);
            led   : out STD_LOGIC_VECTOR (7 downto 0)
        );
    end component;

    -- 3. Signaux internes pour relier le banc de test à notre composant
    signal clk_tb : std_logic := '0';
    signal sw_tb  : std_logic_vector(7 downto 0) := (others => '0');
    signal led_tb : std_logic_vector(7 downto 0);

    -- Période de l'horloge 100 MHz = 10 ns
    constant CLK_PERIOD : time := 10 ns;

begin

    -- 4. Instanciation (câblage) de ton vrai circuit (appelé UUT : Unit Under Test)
    uut: led_controller 
        port map (
            clk => clk_tb,
            sw  => sw_tb,
            led => led_tb
        );

    -- 5. Générateur d'horloge infini (bascule toutes les 5 ns -> période de 10 ns)
    clk_process : process
    begin
        clk_tb <= '0';
        wait for CLK_PERIOD / 2;
        clk_tb <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    -- 6. Scénario de test (Stimuli) : on joue avec les interrupteurs dans le temps
    stim_proc: process
    begin
        -- Au début (t = 0 ns), tout est à zéro
        sw_tb <= "00000000";
        wait for 50 ns;

        -- À t = 50 ns : on active les interrupteurs 0 et 2
        sw_tb <= "00000101";
        wait for 100 ns;

        -- À t = 150 ns : on active tous les interrupteurs (y compris SW7 pour le clignotement)
        sw_tb <= "11111111";
        wait for 200 ns;

        -- Fin du scénario
        wait;
    end process;

end Behavioral;
