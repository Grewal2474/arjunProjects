library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity dec3to8 is
  port ( S  : in  std_logic_vector(2 downto 0);
         En : in  std_logic;
         Y  : out std_logic_vector(7 downto 0));
end dec3to8;

architecture Behavior of dec3to8 is
begin
  process (S, En)
  begin
    Y <= (others => '0');
    if En = '1' then
      Y(to_integer(unsigned(S))) <= '1';
    end if;
  end process;
end Behavior;