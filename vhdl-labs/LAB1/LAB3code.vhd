LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

-- Placeholder logic: input n (0 to 8) gives dummy ID digit n+1. Not a real student number.
ENTITY LAB3CODE IS
PORT (
S0,S1,S2,S3: IN STD_LOGIC ; 
X,Y,Z,W : OUT STD_LOGIC); -- x = s0, Y = s1, Z = s2, W = s3
end LAB3CODE;

ARCHITECTURE Behavior OF LAB3CODE IS
BEGIN
X <= (NOT S0 AND NOT S3) OR (NOT S0 AND NOT S1 AND NOT S2);
Y <= (S0 AND NOT S1 AND NOT S3) OR (NOT S0 AND S1 AND NOT S3);
Z <= (S0 AND S1 AND NOT S2 AND NOT S3) OR (NOT S1 AND S2 AND NOT S3) OR (NOT S0 AND S2 AND NOT S3);
W <= (S0 AND S1 AND S2 AND NOT S3) OR (NOT S0 AND NOT S1 AND NOT S2 AND S3);
END behavior;