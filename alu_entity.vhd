library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
    port (
        a : in std_logic_vector(3 downto 0);
        b : in std_logic_vector(3 downto 0);
        sel : in std_logic_vector(2 downto 0);
        y : out std_logic_vector(3 downto 0)
    );
end alu;

architecture behavioral of alu is
begin
    process(a, b, sel)
    begin
        case sel is

            when "000" =>
                y <= std_logic_vector(unsigned(a) + unsigned(b));

            when "001" =>
                y <= std_logic_vector(unsigned(a) - unsigned(b));
            
            when "010" =>
                y <= a and b;

            when "011" =>
                y <= a or b;
            
            when "100" =>
                y <= a xor b;
            
            when "101" =>
                y <= not a;
            
            when "110" =>
                y <= std_logic_vector(shift_left(unsigned(a), 1));
            
            when "111" =>
                y <= std_logic_vector(shift_right(unsigned(a), 1));
            
            when others =>
                y <= "0000";
            
        end case;
    end process;

end behavioral;