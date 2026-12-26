
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity compt_generic is
        generic (
            N : integer := 8
            );
        port (
            clk : in STD_LOGIC;
            Q : out STD_LOGIC_VECTOR(N-1 downto 0)
            ); 
end compt_generic;

architecture Behavioral of compt_generic is
    signal compt : UNSIGNED(N-1 downto 0) := (others => '0');
    signal div_compt : UNSIGNED(25 downto 0) := (others => '0');
begin

    process(clk)
    begin  
        if rising_edge(clk) then
            if div_compt = 49999999 then 
                div_compt <= (others => '0');
                compt <= compt + 1;
             else
                div_compt <= div_compt + 1;
             end if;  
        end if; 
    end process;     
    
    Q <= STD_LOGIC_VECTOR(compt);
        
end Behavioral;
