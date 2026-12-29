LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY dec IS
    PORT (
        w  : IN STD_LOGIC_VECTOR(1 DOWNTO 0); -- 2-bit select/input vector
        En : IN STD_LOGIC;                     -- Enable signal
        y  : OUT STD_LOGIC_VECTOR(3 DOWNTO 0) -- 4-bit decoded output
    );
END ENTITY dec;

ARCHITECTURE behavioral OF dec IS
BEGIN
    PROCESS (w, En)
    BEGIN
        IF (En = '1') THEN
            CASE w IS
                WHEN "00"   => y <= "0001";
                WHEN "01"   => y <= "0010";
                WHEN "10"   => y <= "0100";
                WHEN "11"   => y <= "1000";
                WHEN OTHERS => y <= "0000";
            END CASE;
        ELSE
            y <= "0000"; -- Outputs are disabled (all zeros) when En = '0'
        END IF;
    END PROCESS;
END ARCHITECTURE behavioral;