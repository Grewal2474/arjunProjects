library ieee;
use ieee.std_logic_1164.all;

entity seg7yn is
  port ( YN  : in  std_logic;
         Seg : out std_logic_vector(0 to 6));
end seg7yn;

architecture Behavior of seg7yn is
begin
  Seg <= "1000100" when YN = '1' else "1101010";   -- y : b,c,d,f,g on;  n : c,e,g on
end Behavior;