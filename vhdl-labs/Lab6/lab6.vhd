library ieee;
use ieee.std_logic_1164.all;

entity lab6 is
  port ( Clock, Resetn, data_in : in  std_logic;
         A, B          : in  std_logic_vector(7 downto 0);
         Result        : out std_logic_vector(7 downto 0);
         Neg, YN       : out std_logic;
         HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : out std_logic_vector(0 to 6);
         State, IDdigit : out std_logic_vector(3 downto 0);
         OPsel          : out std_logic_vector(15 downto 0));
end lab6;

architecture structural of lab6 is
  signal QA, QB    : std_logic_vector(7 downto 0);
  signal cur_state, stu_id, r1, r2 : std_logic_vector(3 downto 0);
  signal OP        : std_logic_vector(15 downto 0);
  signal rst, neg_sig, yn_sig : std_logic;
  signal id_unused : std_logic_vector(0 to 6);
begin
  rst <= not Resetn;

  latch11_A : entity work.latch1 port map (A => A, Resetn => Resetn, Clock => Clock, Q => QA);
  latch12_B : entity work.latch1 port map (A => B, Resetn => Resetn, Clock => Clock, Q => QB);

  Ctrl_FSM : entity work.machine port map (clk => Clock, data_in => data_in, reset => rst,
                                           student_id => stu_id, current_state => cur_state);
  Ctrl_DEC : entity work.dec4to16 port map (S => cur_state, En => '1', OP => OP);

  ALU_core : entity work.alu port map (Clock => Clock, A => QA, B => QB, OP => OP,
                                       Neg => neg_sig, R1 => r1, R2 => r2);

  Cond_j   : entity work.idmatch port map (B => QB, student_id => stu_id, YN => yn_sig);

  Disp_R2 : entity work.sseg7 port map (bcd => r2,     leds => HEX1, neg => '0',     ledss => HEX3);
  Disp_R1 : entity work.sseg7 port map (bcd => r1,     leds => HEX0, neg => neg_sig, ledss => HEX2);
  Disp_ID : entity work.sseg7 port map (bcd => stu_id, leds => HEX4, neg => '0',     ledss => id_unused);
  Disp_YN : entity work.seg7yn port map (YN => yn_sig, Seg => HEX5);

  Neg     <= neg_sig;
  YN      <= yn_sig;
  Result  <= r2 & r1;
  State   <= cur_state;
  IDdigit <= stu_id;
  OPsel   <= OP;
end structural;