library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity FourBit_Logic is
    port (
        A    : in STD_LOGIC_VECTOR(3 downto 0);
        SEL  : in STD_LOGIC_VECTOR(2 downto 0);  
        N    : in STD_LOGIC; 
		  RES    : out STD_LOGIC_VECTOR(3 downto 0)
    );
end FourBit_Logic;

architecture behv of FourBit_Logic is
begin
    process(A, N, SEL)
    begin
        case SEL is
            when "000" => RES <= std_logic_vector(shift_left(unsigned(A), 1));
            when "001" => RES <= std_logic_vector(shift_right(unsigned(A), 1));
            when "010" => RES <= std_logic_vector(shift_right(signed(A), 1));
            when "011" => RES <= A(2 downto 0) & A(3); 
            when "100" => RES <= A(0) & A(3 downto 1);
            when "101" => RES <= (0 => NOT N, 1 => '0', 2 => '0', 3 => '0');
            when "110" => RES <= NOT A;
            when "111" => RES <= A;
            when others => RES <= (others => '0');
        end case;
    end process;
end behv;
		
