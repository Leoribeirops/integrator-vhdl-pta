--####################################################################

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_SIGNED.ALL;
USE ieee.std_logic_arith.all;
--USE work.comp_somadores.all;

ENTITY SUM_GEN IS
GENERIC (N: INTEGER:=32; K : integer  :=2);
PORT ( A,B : IN STD_LOGIC_VECTOR(N-1 DOWNTO 0);
       Y   : OUT STD_LOGIC_VECTOR(N-1 DOWNTO 0)
      );
END SUM_GEN;
ARCHITECTURE COMP OF SUM_GEN IS
BEGIN
Y<= A + B;

END COMP;

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_SIGNED.ALL;
USE ieee.std_logic_arith.all;
--USE work.comp_somadores.all;

ENTITY SUM_GEN_2 IS
GENERIC (N: INTEGER:=32);
PORT ( A,B : IN STD_LOGIC_VECTOR(N-1 DOWNTO 0);
       Y   : OUT STD_LOGIC_VECTOR(N-1 DOWNTO 0)
      );
END SUM_GEN_2;
ARCHITECTURE COMP OF SUM_GEN_2 IS
BEGIN
Y<= A + B;
END COMP;

-----------------------------------------------------------
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE ieee.std_logic_arith.all;
USE IEEE.STD_LOGIC_SIGNED.ALL;

ENTITY REG_GEN IS
GENERIC (N: INTEGER);
PORT(clock,LD, CL: IN STD_LOGIC;
     A: IN STD_LOGIC_VECTOR(N-1 DOWNTO 0);
     S: OUT STD_LOGIC_VECTOR (N-1 DOWNTO 0));
END REG_GEN;

ARCHITECTURE COMP OF REG_GEN IS
SIGNAL MS: STD_LOGIC_VECTOR(N -1 DOWNTO 0);
BEGIN
PROCESS(clock,CL)
BEGIN
IF CL = '1' THEN
MS  <= (others => '0');
ELSIF (clock'event and clock='1')then
if LD ='1' then
MS <= A;
else
MS<=MS;
end if;
end if;
S<=MS;
END PROCESS;
END COMP;

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_SIGNED.ALL;
USE ieee.std_logic_arith.all;

ENTITY MULT_GEN IS
GENERIC (N: INTEGER);
PORT ( A,B : IN STD_LOGIC_VECTOR(N-1 DOWNTO 0);
       Y   : OUT STD_LOGIC_VECTOR(2*N-1 DOWNTO 0)
      );
END MULT_GEN;
ARCHITECTURE COMP OF MULT_GEN IS
BEGIN
Y <= A * B;

END COMP;

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE ieee.std_logic_arith.all;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY TRUN_GEN_C IS
GENERIC (N: INTEGER);
PORT	(A: IN STD_LOGIC_VECTOR(4*N-1 DOWNTO 0);
	 Y: OUT STD_LOGIC_VECTOR(2*N-1 DOWNTO 0));
END TRUN_GEN_C;

ARCHITECTURE COMP7 OF TRUN_GEN_C IS
BEGIN
--Y <= A(4*N-1)&A(3*N-4 DOWNTO N+6);--7
--Y <= A(4*N-1)&A(3*N-2 DOWNTO N);--8 funciona 1,50,25
--Y <= A(4*N-1)&A(3*N-1 DOWNTO N+1);--9
--Y <= A(4*N-1)&A(3*N DOWNTO N+2);--10
--Y <= A(4*N-1)&A(3*N+1 DOWNTO N+3); --11
Y <= A(4*N-1)&A(3*N+2 DOWNTO N+4);--12  *
--Y <= A(4*N-1)&A(3*N+3 DOWNTO N+5);--13
--Y <= A(4*N-1)&A(3*N+4 DOWNTO N+6);--14
END COMP7;

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_signed.all;

entity div32 is
    generic (N : integer := 16);
    port (
        A : in std_logic_vector(N-1 downto 0);
        Y : out std_logic_vector(N-1 downto 0)
    );
end entity;

architecture behavior of div32 is
    signal A_signed : std_logic_vector(N-1 downto 0);
    signal temp     : std_logic_vector(N-1 downto 0);
begin
    process(A)
        variable temp_var : std_logic_vector(N-1 downto 0);
    begin
        A_signed <= A;

        -- Fazendo shift aritmético manual (preservando o bit de sinal):
        -- Shift Right Arithmetic por 5 (dividir por 32)
        temp_var := (others => A(N-1));  -- Preenche com o bit de sinal
        temp_var(N-6 downto 0) := A(N-1 downto 5);
        temp <= temp_var;

        Y <= temp;
    end process;
end architecture;

--------------------------------------------------------------
library ieee;
USE IEEE.STD_LOGIC_1164.ALL;
USE ieee.std_logic_arith.all;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY twoscompliment is
generic (N:integer:=32);
PORT ( 
           --Inputs
           A : in std_logic_vector (N-1 downto 0);
           --Outputs
           Y : out std_logic_vector (N-1 downto 0)
);
end twoscompliment;

architecture COMP of twoscompliment is
signal A_aux: STD_LOGIC_VECTOR(N-1 DOWNTO 0);
 begin
  A_aux<=(not A);
  Y <= A_aux + '1';
 end COMP;


 -------------------- File comp_gen.vhd: ----------------------
 LIBRARY ieee;
 USE ieee.std_logic_1164.all;

PACKAGE comp_gen IS

COMPONENT SUM_GEN IS
GENERIC (N: INTEGER:=32; K : integer  :=2);
--GENERIC (N: INTEGER);
PORT ( A,B : IN STD_LOGIC_VECTOR(N-1 DOWNTO 0);
       Y   : OUT STD_LOGIC_VECTOR(N-1 DOWNTO 0)
      );
END COMPONENT;

COMPONENT REG_GEN IS
GENERIC (N: INTEGER);
PORT(clock,LD, CL: IN STD_LOGIC;
     A: IN STD_LOGIC_VECTOR(N-1 DOWNTO 0);
     S: OUT STD_LOGIC_VECTOR (N-1 DOWNTO 0));
END COMPONENT;

COMPONENT MULT_GEN IS
GENERIC (N: INTEGER);
PORT ( A,B : IN STD_LOGIC_VECTOR(N-1 DOWNTO 0);
       Y   : OUT STD_LOGIC_VECTOR(2*N-1 DOWNTO 0)
      );
END COMPONENT;

COMPONENT TRUN_GEN_C IS
GENERIC (N: INTEGER);
PORT	(A: IN STD_LOGIC_VECTOR(4*N-1 DOWNTO 0);
	 Y: OUT STD_LOGIC_VECTOR(2*N-1 DOWNTO 0));
END COMPONENT;

COMPONENT twoscompliment is
	GENERIC (N: INTEGER:= 32);
	PORT ( 
			   --Inputs
			   A : in std_logic_vector (N-1 downto 0);
			   --Outputs
			   Y : out std_logic_vector (N-1 downto 0)
	);
END COMPONENT;

COMPONENT div32 is
    generic (N : integer := 16);
    port (
        A : in std_logic_vector(N-1 downto 0);
        Y : out std_logic_vector(N-1 downto 0)
    );
end COMPONENT;

END comp_gen;


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_arith.all;
USE ieee.std_logic_signed.all;
USE work.comp_gen.all;
--USE work.comp_somadores.all;
-----------------------------------------------------
ENTITY integrador_par IS
generic (N:integer:=16);
	--generic (N_C:integer:=4); --50 funciona
	PORT ( reset,clock, Ld: IN STD_LOGIC;  
		X: IN STD_LOGIC_VECTOR(N-1 DOWNTO 0);
		S: OUT STD_LOGIC_VECTOR(N-1 DOWNTO 0));
END integrador_par;

-----------------------------------------------------
ARCHITECTURE comportamento OF integrador_par IS

SIGNAL X1, X2, X3, X4, X5, X6, X7, X8, X9, X10: STD_LOGIC_VECTOR(N-1 DOWNTO 0);
SIGNAL X11, X12, X13, X14, X15, X16, X17, X18, X19, X20: STD_LOGIC_VECTOR(N-1 DOWNTO 0);
SIGNAL X21, X22, X23, X24, X25, X26, X27, X28, X29, X30: STD_LOGIC_VECTOR(N-1 DOWNTO 0);
SIGNAL X31, X32, X33: STD_LOGIC_VECTOR(N-1 DOWNTO 0);


SIGNAL T0, T1: STD_LOGIC_VECTOR(N-1 DOWNTO 0);
SIGNAL T11, T12, T13, T14, T15 : STD_LOGIC_VECTOR(N-1 DOWNTO 0);
SIGNAL SUM1, SUM2, SUM3 :STD_LOGIC_VECTOR(N-1 DOWNTO 0);
BEGIN



--====================================================
-- 
-- h(n)= y(n) + y(n-1)+ y(n-2)+ y(n-3)+ y(n-4)

--- Registrador de deslocamento para salvar valores passados da entrada X
R1: REG_GEN generic map(N) port map(clock,Ld,reset,X,X1);   
R2: REG_GEN generic map(N) port map(clock,Ld,reset,X1,X2);  -- 
R3: REG_GEN generic map(N) port map(clock,Ld,reset,X2,X3);  -- 
R4: REG_GEN generic map(N) port map(clock,Ld,reset,X3,X4);   
R5: REG_GEN generic map(N) port map(clock,Ld,reset,X4,X5);  -- 
R6: REG_GEN generic map(N) port map(clock,Ld,reset,X5,X6);  -- 
R7: REG_GEN generic map(N) port map(clock,Ld,reset,X6,X7);   
R8: REG_GEN generic map(N) port map(clock,Ld,reset,X7,X8);  -- 
R9: REG_GEN generic map(N) port map(clock,Ld,reset,X8,X9);  -- 
R10: REG_GEN generic map(N) port map(clock,Ld,reset,X9,X10);   
R11: REG_GEN generic map(N) port map(clock,Ld,reset,X10,X11);  -- 
R12: REG_GEN generic map(N) port map(clock,Ld,reset,X11,X12);  -- 
R13: REG_GEN generic map(N) port map(clock,Ld,reset,X12,X13);   
R14: REG_GEN generic map(N) port map(clock,Ld,reset,X13,X14);  -- 
R15: REG_GEN generic map(N) port map(clock,Ld,reset,X14,X15);  -- 
R16: REG_GEN generic map(N) port map(clock,Ld,reset,X15,X16);   
R17: REG_GEN generic map(N) port map(clock,Ld,reset,X16,X17);  -- 
R18: REG_GEN generic map(N) port map(clock,Ld,reset,X17,X18);  -- 
R19: REG_GEN generic map(N) port map(clock,Ld,reset,X18,X19);   
R20: REG_GEN generic map(N) port map(clock,Ld,reset,X19,X20);  -- 
R21: REG_GEN generic map(N) port map(clock,Ld,reset,X20,X21);  -- 
R22: REG_GEN generic map(N) port map(clock,Ld,reset,X21,X22);   
R23: REG_GEN generic map(N) port map(clock,Ld,reset,X22,X23);  -- 
R24: REG_GEN generic map(N) port map(clock,Ld,reset,X23,X24);  -- 
R25: REG_GEN generic map(N) port map(clock,Ld,reset,X24,X25);   
R26: REG_GEN generic map(N) port map(clock,Ld,reset,X25,X26);  -- 
R27: REG_GEN generic map(N) port map(clock,Ld,reset,X26,X27);  -- 
R28: REG_GEN generic map(N) port map(clock,Ld,reset,X27,X28);   
R29: REG_GEN generic map(N) port map(clock,Ld,reset,X28,X29);  -- 
R30: REG_GEN generic map(N) port map(clock,Ld,reset,X29,X30);   
R31: REG_GEN generic map(N) port map(clock,Ld,reset,X30,X31);  -- 
R32: REG_GEN generic map(N) port map(clock,Ld,reset,X31,X32);   


R33: REG_GEN generic map(N) port map(clock,Ld,reset,X32,X33);  -- 

RAC_i: REG_GEN generic map(N) port map(clock,Ld,reset,SUM1,SUM2);

SM0: SUM_GEN generic map(N) PORT MAP (SUM2, X1, T0);
c2_1: twoscompliment generic map(N) port map(X33, T1);
SM3: SUM_GEN generic map(N) PORT MAP (T0, T1, SUM1);

S<= SUM2;

END comportamento;
