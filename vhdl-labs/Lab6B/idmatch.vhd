library ieee;
use ieee.std_logic_1164.all;

entity idmatch is
  port ( B          : in  std_logic_vector(7 downto 0);
         student_id : in  std_logic_vector(3 downto 0);
         YN         : out std_logic);
end idmatch;

architecture Behavior of idmatch is
begin
  YN <= '1' when (B(7 downto 4) = student_id) or (B(3 downto 0) = student_id) else '0';
end Behavior;