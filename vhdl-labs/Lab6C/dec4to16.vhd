library ieee;
use ieee.std_logic_1164.all;

entity dec4to16 is
  port ( S  : in  std_logic_vector(3 downto 0);
         En : in  std_logic;
         OP : out std_logic_vector(15 downto 0));
end dec4to16;

architecture structural of dec4to16 is
  signal enLow, enHigh : std_logic;
begin
  enLow  <= (not S(3)) and En;
  enHigh <= S(3) and En;
  dec_low  : entity work.dec3to8 port map (S => S(2 downto 0), En => enLow,  Y => OP(7 downto 0));
  dec_high : entity work.dec3to8 port map (S => S(2 downto 0), En => enHigh, Y => OP(15 downto 8));
end structural;