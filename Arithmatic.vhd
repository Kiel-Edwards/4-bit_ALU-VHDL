library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Arithmatic is
    port (
        A    : in STD_LOGIC_VECTOR(3 downto 0);
        B    : in STD_LOGIC_VECTOR(3 downto 0);
        SEL  : in STD_LOGIC_VECTOR(1 downto 0);  
        OUTR : out STD_LOGIC_VECTOR(3 downto 0);
        N    : out STD_LOGIC;
		  Z    : out STD_LOGIC;
		  CFlag: out STD_LOGIC; 
        V    : out STD_LOGIC
    );
end Arithmatic;

architecture behv of Arithmatic is

    component Arithmatic_1bit
        port (
            A, B, Cin : in STD_LOGIC;
            SEL		 : in STD_LOGIC_VECTOR(1 downto 0);
				RES, Cout : out STD_LOGIC
        );
    end component;

    component SignLogic
        port (
            A	 	: in STD_LOGIC_VECTOR(3 downto 0);
				B  	: in STD_LOGIC_VECTOR(3 downto 0);
            SEL 	: in STD_LOGIC_VECTOR(1 downto 0);
				MA 	: out STD_LOGIC_VECTOR(3 downto 0);
				MB    : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    signal C  : STD_LOGIC_VECTOR(3 downto 0);
    signal NA : STD_LOGIC_VECTOR(3 downto 0);
    signal NB : STD_LOGIC_VECTOR(3 downto 0);
	 signal internal_OUTR : STD_LOGIC_VECTOR(3 downto 0);

begin
    SL: SignLogic 
	 port map (
			A => A, 
			B => B, 
			SEL => SEL, 
			MA => NA, 
			MB => NB
			);

    A0: Arithmatic_1bit port map (
        A    => NA(0),
        B    => NB(0),
        SEL  => SEL,
        Cin  => SEL(0),
        RES  => internal_OUTR(0),
        Cout => C(0)
    );

    A1: Arithmatic_1bit port map (
        A    => NA(1),
        B    => NB(1),
        SEL  => SEL,
        Cin  => C(0),
        RES  => internal_OUTR(1),
        Cout => C(1)
    );

    A2: Arithmatic_1bit port map (
        A    => NA(2),
        B    => NB(2),
        SEL  => SEL,
        Cin  => C(1),
        RES  => internal_OUTR(2),
        Cout => C(2)
    );

    A3: Arithmatic_1bit port map (
        A    => NA(3),
        B    => NB(3),
        SEL  => SEL,
        Cin  => C(2),
        RES  => internal_OUTR(3),
        Cout => C(3)
    );
	 
	 CFlag <= C(3) or C(2) or C(1) or Sel(0);
	 OUTR  <= internal_OUTR;
    process(internal_OUTR, C)
    begin
        N <= internal_OUTR(3);  
        V <= C(3);     
    end process;
	 
	 process(internal_OUTR)
	  begin
		case internal_OUTR is
			when "0000" => Z <= '1';
			when others => Z <= '0';
		end case;
	 end process;

end behv;
