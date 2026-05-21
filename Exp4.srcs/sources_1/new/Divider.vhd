----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/23/2025 06:44:38 PM
-- Design Name: 
-- Module Name: Divider - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;
entity Divider is
  Port( CLK_IN  : in  STD_LOGIC;
        CLK_OUT : out STD_LOGIC);
end Divider;

architecture Behavioral of Divider is
  signal counter : integer := 0;
begin
  process(CLK_IN)
    variable clockOut : std_logic := '0';
  begin
    if (CLK_IN'event and CLK_IN = '1') then
      if (counter = 49999999) then
        counter <= 0;
        clockOut := not clockOut;
      else
        counter <= counter + 1;
      end if;
    end if;
    CLK_OUT <= clockOut;
  end process;
end Behavioral;

end Behavioral;
