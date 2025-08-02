library IEEE;
Use IEEE.STD_LOGIC_1164.ALL;
Use IEEE.NUMERIC_STD.all;  

Entity Logic is
Port (	A: in STD_LOGIC_VECTOR (3 downto 0);
			B: in STD_LOGIC_VECTOR (3 downto 0);
			SEL: in STD_LOGIC_VECTOR (1 downto 0);
			RES: out STD_LOGIC_VECTOR (3 downto 0)
);
End Logic;

Architecture behv of Logic is
Begin
Process (A, B, SEL)
	Begin
		Case SEL is
			when "00" => RES <= A AND B;
			when "01" => RES <= A OR B;
			when "10" => RES <= A XOR B; 
			when "11" => RES <= A XNOR B;
		end case;
    end process;
end behv;