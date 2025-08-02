library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ThreeMux is
    port (
        X    : in STD_LOGIC_VECTOR(3 downto 0);
        Y    : in STD_LOGIC_VECTOR(3 downto 0);
		  Z	 : in STD_LOGIC_VECTOR(3 downto 0);
		  SEL  : in STD_logic_vector(2 downto 0);
        OUTPUT   : out STD_LOGIC_VECTOR(3 downto 0)
    );
end ThreeMux;

architecture behv of ThreeMux is
begin
    process(X, Y, SEL)
        begin
		  case SEL is
				when "000" => OUTPUT <= X;
            when "001" => OUTPUT <= X;
            when "010" => OUTPUT <= Y;
				when "011" => OUTPUT <= Y;
            when "100" => OUTPUT <= Z;
				when "101" => OUTPUT <= Z;
            when "110" => OUTPUT <= Z;
				when "111" => OUTPUT <= Z;
        end case;
    end process;
end behv;