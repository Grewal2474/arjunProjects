LIBRARY ieee ;
USE ieee.std_logic_1164.all ;
ENTITY sseg2 IS
PORT ( bcd : IN STD_LOGIC_VECTOR(3 DOWNTO 0) ;
		 leds : OUT STD_LOGIC_VECTOR(0 TO 6)  ;
		 neg : STD_LOGIC;
		 ledss : OUT STD_LOGIC_VECTOR (0 TO 6));

END sseg2 ;
ARCHITECTURE Behavior OF sseg2 IS
BEGIN
PROCESS ( bcd )
BEGIN
CASE bcd IS    -- abcdefg ALSO IS LOW VOLTAGE HAD TO BE INVERTED
	WHEN "0000" => leds <= "0000001"; -- 0 abcdefg
	WHEN "0001" => leds <= "1001111"; -- 1 bc
	WHEN "0010" => leds <= "0010010"; -- 2 abdeg
	WHEN "0011" => leds <= "0000110"; -- 3 abcdeg
	WHEN "0100" => leds <= "1001100"; -- 4 bcfg
	WHEN "0101" => leds <= "0100100"; -- 5 acdfg
	WHEN "0110" => leds <= "0100000"; -- 6 acdefg
	WHEN "0111" => leds <= "0001111"; -- 7 abc 
	WHEN "1000" => leds <= "0000000"; -- 8 all 
	WHEN "1001" => leds <= "0001100"; -- 9 abcfg
	WHEN "1010" => leds <= "0001000"; -- 10/A abcefg
	WHEN "1011" => leds <= "1100000"; -- 11/B cdefg
	WHEN "1100" => leds <= "0110001"; -- 12/C adef
	WHEN "1101" => leds <= "1000010"; -- 13/D bcdeg
	WHEN "1110" => leds <= "0110000"; -- 14/E adefg
	WHEN "1111" => leds <= "0111000"; -- 15/F aefg
	WHEN OTHERS => leds <= "-------";
	
	END CASE ;
	END PROCESS ;


PROCESS(neg)
BEGIN	
	IF neg = '1' THEN
		ledss <= "1111110";
	ELSE 
		ledss <= "1111111";
	END IF;
		END PROCESS;
END Behavior ;
