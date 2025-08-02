library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity SignLogic is
    port (
        A    : in STD_LOGIC_VECTOR(3 downto 0);
        B    : in STD_LOGIC_VECTOR(3 downto 0);
        SEL  : in STD_LOGIC_VECTOR(1 downto 0);
        MA   : out STD_LOGIC_VECTOR(3 downto 0);
        MB   : out STD_LOGIC_VECTOR(3 downto 0)
    );
end SignLogic;

architecture behv of SignLogic is
begin
    process(A, B, SEL)
    begin
        case SEL(1) is
            when '1' =>  
                MA <= std_logic_vector(signed(A));
                MB <= std_logic_vector(signed(B));
            when others =>  
                MA <= std_logic_vector(unsigned(A));
                MB <= std_logic_vector(unsigned(B));
        end case;
    end process;
end behv;