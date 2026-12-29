LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY lab4johnson IS
   PORT ( Clrn, E, Clkn : IN  STD_LOGIC;   --clrn is your reset button
          STUDENT_ID    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
          Q             : OUT STD_LOGIC_VECTOR(0 TO 2) );
END lab4johnson;

ARCHITECTURE Behavior OF lab4johnson IS
   SIGNAL Qreg : STD_LOGIC_VECTOR(0 TO 2);
BEGIN
   PROCESS (Clrn, Clkn)
   BEGIN
      IF Clrn = '0' THEN
         Qreg <= "000";
      ELSIF (Clkn'EVENT AND Clkn = '0') THEN
         IF E = '1' THEN
            Qreg(0) <= NOT Qreg(2);
            Qreg(1) <= Qreg(0);
            Qreg(2) <= Qreg(1);
         ELSE
            Qreg <= Qreg;
         END IF;
      END IF;

      -- STUDENT_ID represents a dummy 6-digit ID: 456789
      CASE Qreg IS
         WHEN "000" => STUDENT_ID <= "0100";  --d1 = 4
         WHEN "100" => STUDENT_ID <= "0101";  --d2 = 5
         WHEN "110" => STUDENT_ID <= "0110";  --d3 = 6
         WHEN "111" => STUDENT_ID <= "0111";  --d4 = 7
         WHEN "011" => STUDENT_ID <= "1000";  --d5 = 8
         WHEN "001" => STUDENT_ID <= "1001";  --d6 = 9
         WHEN OTHERS => STUDENT_ID <= "----"; --error
      END CASE;
   END PROCESS;

   Q <= Qreg;
END Behavior;