----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/23/2025 05:36:06 PM
-- Design Name: 
-- Module Name: Time_Mux - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;
entity Time_Mux is
 Port (
 CLK : in std_logic;
 Digit0 : in std_logic_vector(3 downto 0);
 Digit1 : in std_logic_vector(3 downto 0);
 BCD_Value : out std_logic_vector(3 downto 0);
 DigSelect : out std_logic
 );
end Time_Mux;
architecture Behavioral of Time_Mux is
 signal state : std_logic := '0';
 signal count : unsigned(31 downto 0) := (others => '0');
begin
 process(CLK)
 begin
 if rising_edge(CLK) then
 if count = 1000000 - 1 then
 state <= not state;
 count <= (others => '0');
 else
 count <= count + 1;
 end if;
 if state = '0' then
 BCD_Value <= Digit0;
 DigSelect <= '0';
 else
 BCD_Value <= Digit1;
 DigSelect <= '1';
 end if;
 end if;
 end process;
end Behavioral;
