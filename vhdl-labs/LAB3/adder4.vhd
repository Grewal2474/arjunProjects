	LIBRARY ieee;
	USE ieee.std_logic_1164.all;
	USE ieee.std_logic_unsigned.all; -- literally just the titanic from lectures 

ENTITY adder4 IS
		PORT ( Cin : IN STD_LOGIC; -- M value, if 1 y is put through an xor gate. meaning 1s comp with a carry in of 1, turning into 2s comp.
			X, Y : IN STD_LOGIC_VECTOR(3 DOWNTO 0); -- conv back by looking at msb for + or -, inverting the last 3 bits then adding 1. 
			S : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
			neg : OUT STD_LOGIC;
			Cout : OUT STD_LOGIC;
			Overflow : OUT STD_LOGIC );

END adder4 ;
ARCHITECTURE Behavior OF adder4 IS
	SIGNAL Yx	: STD_LOGIC_VECTOR(3 DOWNTO 0); -- value of the xor ed y val 
	SIGNAL Sum  : STD_LOGIC_VECTOR(4 DOWNTO 0) ;
	SIGNAL Neg_i	: STD_LOGIC; 
BEGIN
Yx(0) <= Y(0) XOR  Cin;
Yx(1) <= Y(1) XOR  Cin;
Yx(2) <= Y(2) XOR  Cin;
Yx(3) <= Y(3) XOR  Cin;
Sum <= ('0' & X) + ('0' & Yx) + Cin;

Neg_i <= Cin AND NOT sum(4);
neg <= Neg_i;

S <= (NOT Sum(3 DOWNTO 0)) + 1 WHEN Neg_i = '1' ELSE Sum(3 DOWNTO 0 );
Cout <= Sum(4);
Overflow <= Sum(4) XOR X(3) XOR Yx(3) XOR Sum(3) ;

END Behavior ;
