library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Arithmatic_1bit is
    port (
        A, B     : in  STD_LOGIC;
        SEL      : in  STD_LOGIC_VECTOR(1 downto 0);
        Cin      : in  STD_LOGIC;
        RES      : out STD_LOGIC;
        Cout     : out STD_LOGIC
    );
end Arithmatic_1bit;
architecture behv of Arithmatic_1bit is

    component Full_adder
        port (
            A, B, Cin : in STD_LOGIC;
            S, Cout   : out STD_LOGIC
        );
    end component;
	 
	 component B_logic
		port (
				B		: in STD_LOGIC;
				SEL   : in STD_LOGIC_VECTOR(1 downto 0);
				B_mod : out STD_LOGIC
				);
		end component;	
 
	 
    signal MB : STD_LOGIC;
	 

begin
    BL: B_logic
        port map(
            B     => B,
            SEL   => SEL,     
            B_mod => MB
        );

    FA: Full_adder
        port map (
            A    => A,
            B    => MB,
            Cin  => Cin,
            S    => RES,
            Cout => Cout
        );
end behv;