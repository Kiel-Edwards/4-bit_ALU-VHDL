library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity B_logic is
    port (
        B    : in STD_LOGIC;
        SEL  : in STD_LOGIC_VECTOR(1 downto 0);
        B_mod : out STD_LOGIC
    );
end B_logic;

architecture behv of B_logic is
begin
process(B, SEL)
	begin
	case SEL is
    when "01" => B_mod <= Not B;
	 when "11" => B_mod <= Not B;
	 when others => B_mod <= B;
	end case;
	end process;
end behv;