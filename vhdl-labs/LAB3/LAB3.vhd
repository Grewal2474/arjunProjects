LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

-- Placeholder logic: input n (0 to 8) gives dummy ID digit n+1. Not a real student number.
ENTITY LAB3 IS
PORT (
S: IN STD_LOGIC_VECTOR (3 downto 0); 
L: OUT STD_LOGIC_VECTOR (3 downto 0) );
end LAB3;

ARCHITECTURE Behavior OF LAB3 IS
BEGIN
L(3) <= (S(0) AND S(1) AND S(2) AND NOT S(3)) OR (NOT S(0) AND NOT S(1) AND NOT S(2) AND S(3));
L(2) <= (S(0) AND S(1) AND NOT S(2) AND NOT S(3)) OR (NOT S(1) AND S(2) AND NOT S(3)) OR (NOT S(0) AND S(2) AND NOT S(3));
L(1) <= (S(0) AND NOT S(1) AND NOT S(3)) OR (NOT S(0) AND S(1) AND NOT S(3));
L(0) <= (NOT S(0) AND NOT S(3)) OR (NOT S(0) AND NOT S(1) AND NOT S(2));





END behavior;