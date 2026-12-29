library ieee;
use ieee.std_logic_1164.all;
entity machine is
port
(
clk : in std_logic;
data_in : in std_logic;
reset : in std_logic;
student_id : out std_logic_vector(3 downto 0);
current_state : out std_logic_vector(3 downto 0)
);
end entity;
architecture fsm of machine is
-- 9 states for  9 digits of the student id
type state_type is (s0, s1, s2, s3, s4, s5, s6, s7, s8);
-- Register to hold the current state
signal yfsm : state_type;
begin
-- Next state logic 
process (clk, reset)
begin
if reset = '1' then
yfsm <= s0;
elsif (clk'EVENT and clk = '1') then
case yfsm is
when s0 =>
if data_in = '1' then yfsm <= s2; else yfsm <= s0; end if; -- if else statements, if it meets criteria goes next.
when s1 =>
if data_in = '1' then yfsm <= s3; else yfsm <= s1; end if;
when s2 =>
if data_in = '1' then yfsm <= s4; else yfsm <= s2; end if;
when s3 =>
if data_in = '1' then yfsm <= s8; else yfsm <= s3; end if;
when s4 =>
if data_in = '1' then yfsm <= s1; else yfsm <= s4; end if;
when s5 =>
if data_in = '1' then yfsm <= s7; else yfsm <= s5; end if;
when s6 =>
if data_in = '1' then yfsm <= s5; else yfsm <= s6; end if;
when s7 =>
if data_in = '1' then yfsm <= s0; else yfsm <= s7; end if;
when s8 =>
if data_in = '1' then yfsm <= s6; else yfsm <= s8; end if;
end case;
end if;
end process;
-- Moore output logic: depends only on current state
-- State Sn outputs the (n+1)th digit of the student ID.
-- "1110" is the default (E) for any invalid case; use the code your
-- Lab 3 seven-segment module treats as E.
process (yfsm)
begin
student_id <= "1110";
current_state <= "1110";

case yfsm is
when s0 => student_id <= "0001"; current_state <= "0000"; -- 1
when s1 => student_id <= "0010"; current_state <= "0001"; -- 2
when s2 => student_id <= "0011"; current_state <= "0010"; -- 3
when s3 => student_id <= "0100"; current_state <= "0011"; -- 4
when s4 => student_id <= "0101"; current_state <= "0100"; -- 5
when s5 => student_id <= "0110"; current_state <= "0101"; -- 6
when s6 => student_id <= "0111"; current_state <= "0110"; -- 7
when s7 => student_id <= "1000"; current_state <= "0111"; -- 8
when s8 => student_id <= "1001"; current_state <= "1000"; -- 9
end case;
end process;
end architecture;