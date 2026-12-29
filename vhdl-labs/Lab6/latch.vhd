library ieee;
use ieee.std_logic_1164.all;

entity latch is
  port ( A             : in  std_logic_vector(7 downto 0);
         Resetn, Clock : in  std_logic;
         Q             : out std_logic_vector(7 downto 0));
end latch;

architecture Behavior of latch is
begin
  process (Resetn, Clock)
  begin
    if Resetn = '0' then
      Q <= "00000000";
    elsif rising_edge(Clock) then
      Q <= A;
    end if;
  end process;
end Behavior;