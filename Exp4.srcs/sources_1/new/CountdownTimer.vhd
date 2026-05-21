--------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/22/2025 09:36:43 PM
-- Design Name: 
-- Module Name: CountdownTimer - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity CountdownTimer is
    Port ( clk : in STD_LOGIC;
           set : in STD_LOGIC;
           InitValue1 : in STD_LOGIC_VECTOR (3 downto 0);
           InitValue0 : in STD_LOGIC_VECTOR (3 downto 0);
           Digit1 : out STD_LOGIC_VECTOR (3 downto 0);
           Digit0 : out STD_LOGIC_VECTOR (3 downto 0);
           Timer_Done : out STD_LOGIC);
end CountdownTimer;

architecture Behavioral of CountdownTimer is
signal CountV0,CountV1 : std_logic_vector (3 downto 0);
signal Done : std_logic := '0';

begin
  process(clk, set)
  begin
    if set = '1' then
      CountV1 <= InitValue1;
      CountV0 <= InitValue0;
      Done    <= '0';

    elsif rising_edge(clk) then
      if Done = '0' then
        if CountV0 = "0000" then
          if CountV1 = "0000" then
            Done <= '1';
          else
            CountV1 <= CountV1 - 1;
            CountV0 <= "1001";
          end if;
        else
          CountV0 <= CountV0 - 1;
        end if;
      end if;
    end if;
  end process;

  Digit1 <= CountV1;
  Digit0 <= CountV0;
  Timer_Done <= Done;

end Behavioral;
