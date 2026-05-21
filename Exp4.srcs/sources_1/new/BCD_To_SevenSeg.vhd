----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/23/2025 05:38:49 PM
-- Design Name: 
-- Module Name: BCD_To_SevenSeg - Behavioral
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
entity BCD_To_SevenSeg is
 Port (
 BCD : in std_logic_vector(3 downto 0);
 AA : out std_logic;
 AB : out std_logic;
 AC : out std_logic;
 AD : out std_logic;
 AE : out std_logic;
 AF : out std_logic;
 AG : out std_logic
 );
end BCD_To_SevenSeg;
architecture Behavioral of BCD_To_SevenSeg is
begin
 process(BCD)
 begin
 case BCD is
 when "0000" => -- 0
 AA <= '1'; AB <= '1'; AC <= '1'; AD <= '1'; AE <= '1'; AF <= '1'; AG <= '0';
 when "0001" => -- 1
 AA <= '0'; AB <= '1'; AC <= '1'; AD <= '0'; AE <= '0'; AF <= '0'; AG <= '0';
 when "0010" => -- 2
 AA <= '1'; AB <= '1'; AC <= '0'; AD <= '1'; AE <= '1'; AF <= '0'; AG <= '1';
 when "0011" => -- 3
 AA <= '1'; AB <= '1'; AC <= '1'; AD <= '1'; AE <= '0'; AF <= '0'; AG <= '1';
 when "0100" => -- 4
 AA <= '0'; AB <= '1'; AC <= '1'; AD <= '0'; AE <= '0'; AF <= '1'; AG <= '1';
 when "0101" => -- 5
 AA <= '1'; AB <= '0'; AC <= '1'; AD <= '1'; AE <= '0'; AF <= '1'; AG <= '1';
 when "0110" => -- 6
 AA <= '1'; AB <= '0'; AC <= '1'; AD <= '1'; AE <= '1'; AF <= '1'; AG <= '1';
 when "0111" => -- 7
 AA <= '1'; AB <= '1'; AC <= '1'; AD <= '0'; AE <= '0'; AF <= '0'; AG <= '0';
 when "1000" => -- 8
 AA <= '1'; AB <= '1'; AC <= '1'; AD <= '1'; AE <= '1'; AF <= '1'; AG <= '1';
 when "1001" => -- 9
 AA <= '1'; AB <= '1'; AC <= '1'; AD <= '1'; AE <= '0'; AF <= '1'; AG <= '1';
 when others =>
 AA <= '0'; AB <= '0'; AC <= '0'; AD <= '0'; AE <= '0'; AF <= '0'; AG <= '0'; -- All off
 end case;
 end process;
end Behavioral;
