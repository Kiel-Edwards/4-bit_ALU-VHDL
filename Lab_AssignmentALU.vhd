library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Lab_AssignmentALU is
    port (
        A    : in STD_LOGIC_VECTOR(3 downto 0);
        B    : in STD_LOGIC_VECTOR(3 downto 0);
        SEL  : in STD_LOGIC_VECTOR(3 downto 0);
        RES  : out STD_LOGIC_VECTOR(3 downto 0);
		  V	 : out STD_LOGIC; 
		  N	 : out STD_LOGIC;
		  C    : out STD_LOGIC;
		  Z    : out Std_LOGIC
    );
end Lab_AssignmentALU;

architecture behv of Lab_AssignmentALU is

    component Arithmatic
        port (
            A     : in STD_LOGIC_VECTOR(3 downto 0);
            B     : in STD_LOGIC_VECTOR(3 downto 0);
            SEL   : in STD_LOGIC_VECTOR(1 downto 0);
            V     : out STD_LOGIC;
            N     : out STD_LOGIC;
				Z		: out std_LOGIC;
				CFlag : out STD_LOGIC;
            OUTR  : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    component Logic
        port (
            A    : in STD_LOGIC_VECTOR(3 downto 0);
            B    : in STD_LOGIC_VECTOR(3 downto 0);
            SEL  : in STD_LOGIC_VECTOR(1 downto 0);
            RES  : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;
	 
    component FourBit_logic
        port (
            A    : in STD_LOGIC_VECTOR(3 downto 0);
            Sel  : in STD_LOGIC_VECTOR(2 downto 0);
            N    : in STD_LOGIC;
            RES  : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;
	 
	 component ThreeMUX
        port (
            X     : in STD_LOGIC_VECTOR(3 downto 0);
            Y     : in STD_LOGIC_VECTOR(3 downto 0);
            Z     : in STD_LOGIC_VECTOR(3 downto 0);
            SEL   : in STD_LOGIC_VECTOR(2 downto 0);
            OUTPUT: out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;
		
    -- interal signals
    signal A_RES  : STD_LOGIC_VECTOR(3 downto 0);
    signal L_RES  : STD_LOGIC_VECTOR(3 downto 0);
    signal F_RES  : STD_LOGIC_VECTOR(3 downto 0);
    signal NTemp  : STD_LOGIC;
	 signal ZTemp  : STD_LOGIC;
	 signal CTemp  : STD_LOGIC;

begin
    Arith: Arithmatic
        port map (
            A     => A,
            B     => B,
            SEL   => SEL(1 downto 0),
            V     => V,
				Z     => ZTemp,
            N     => NTemp,
            OUTR  => A_RES,
				CFlag => CTemp
        );

    Log: Logic
        port map (
            A    => A,
            B    => B,
            SEL  => SEL(1 downto 0),
            RES  => L_RES
        );
   
    FLogic: FourBit_logic
        port map (
            A     => A,
            SEL   => SEL(2 downto 0),
            N     => NTemp,
            RES   => F_RES
        );
		  
	 Mux3: ThreeMux
        port map (
            X		 => A_RES,
				Y		 => L_RES,
				Z 		 => F_RES,
            SEL    => SEL(3 downto 1),
            OUTPUT => RES
        );

    process(SEL)
    begin
        if SEL(3 downto 2) = "00" then
            N <= NTemp;
				Z <= ZTemp;
				C <= CTemp;
        else
            N <= '0';
				Z <= '0';
				C <= '0';
        end if;
    end process;

end behv;

