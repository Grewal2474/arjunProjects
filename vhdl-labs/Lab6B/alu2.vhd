library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu2 is
  port ( Clock : in  std_logic;
         A, B  : in  std_logic_vector(7 downto 0);
         OP    : in  std_logic_vector(15 downto 0);
         Neg   : out std_logic;
         R1    : out std_logic_vector(3 downto 0);
         R2    : out std_logic_vector(3 downto 0));
end alu2;

architecture calculation of alu2 is
  signal Result : std_logic_vector(7 downto 0) := (others => '0');
  signal NegSig : std_logic := '0';
begin
  process (Clock)
    variable ua, ub, res : unsigned(7 downto 0);
    variable ng : std_logic;
  begin
    if rising_edge(Clock) then
      ua := unsigned(A);
      ub := unsigned(B);
      res := unsigned(Result);
      ng := '0';
      case OP is
        when "0000000000000001" => res := ua + ub;                 -- 1: sum
        when "0000000000000010" =>                                 -- 2: diff
          if ua >= ub then
            res := ua - ub;
          else
            res := ub - ua;
            ng := '1';
          end if;
        when "0000000000000100" => res := ub - to_unsigned(5, 8);  -- 3: B - 5      (MODIFIED)
        when "0000000000001000" => res := not (ua and ub);         -- 4: NAND
        when "0000000000010000" => res := not (ua or ub);          -- 5: NOR
        when "0000000000100000" =>                                 -- 6: Max(A,B)   (MODIFIED)
          if ua >= ub then
            res := ua;
          else
            res := ub;
          end if;
        when "0000000001000000" => res := ua xor ub;               -- 7: XOR
        when "0000000010000000" => res := ua or ub;                -- 8: OR
        when "0000000100000000" => res := rotate_left(ub, 3);      -- 9: ROL B by 3 (MODIFIED)
        when others => ng := NegSig;
      end case;
      Result <= std_logic_vector(res);
      NegSig <= ng;
    end if;
  end process;

  Neg <= NegSig;
  R1  <= Result(3 downto 0);
  R2  <= Result(7 downto 4);
end calculation;