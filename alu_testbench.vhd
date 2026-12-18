library ieee;
use ieee.std_logic_1164.all;

entity alu_tb is
end alu_tb;

architecture simulation of alu_tb is

    signal a : std_logic_vector(3 downto 0);
    signal b : std_logic_vector(3 downto 0);
    signal sel : std_logic_vector(2 downto 0);
    signal y : std_logic_vector(3 downto 0);

begin

    uut: entity work.alu(behavioral)
        port map (
            a => a,
            b => b,
            sel => sel,
            y => y
        );
    
    stimulus : process
    begin

        a <= "0101";
        b <= "0011";

        -- addition
        sel <= "000";
        wait for 10 ns;
        assert y = "1000"
            report "Addition failed" severity error;
        
        -- subtraction
        sel <= "001";
        wait for 10 ns;
        assert y = "0010"
            report "Subtraction failed" severity error;
        
        -- and
        sel <= "010";
        wait for 10 ns;
        assert y = "0001"
            report "AND failed" severity error;
        
        -- or
        sel <= "011";
        wait for 10 ns;
        assert y = "0111"
            report "OR failed" severity error;
        
        -- xor
        sel <= "100";
        wait for 10 ns;
        assert y = "0110"
            report "XOR failed" severity error;
        
        -- not
        sel <= "101";
        wait for 10 ns;
        assert y = "1010"
            report "NOT failed" severity error;
        
        -- shift left
        sel <= "110";
        wait for 10 ns;
        assert y = "1010"
            report "Shift left failed" severity error;
        
        -- shift right
        sel <= "111";
        wait for 10 ns;
        assert y = "0010"
            report "Shift right failed" severity error;
        
        report "All eight test cases completed";

        wait;

    end process;

end simulation;