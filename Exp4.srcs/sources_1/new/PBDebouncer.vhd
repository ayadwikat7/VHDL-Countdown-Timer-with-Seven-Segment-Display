----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/23/2025 05:23:37 PM
-- Design Name: 
-- Module Name: PBDebouncer - Behavioral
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
entity PBDebouncer is
 Port (
 CLK : in std_logic;
 PB : in std_logic;
 PB_debounced : out std_logic
 );
end PBDebouncer;
architecture Behavioral of PBDebouncer is
 signal PB_old : std_logic := '0'; 
 signal Ton : std_logic := '0';
 signal counter : integer := 0; 
begin
 process(CLK)
 begin
 if rising_edge(CLK) then
 if Ton = '0' then 
 
 if PB /= PB_old then
 Ton <= '1'; 
 
 else
 Ton <= '0';
 end if;
 elsif Ton = '1' then 
 if counter = 1000000 then

 PB_old <= not PB_old; 
 counter <= 0; 
 Ton <= '0';
 else
 counter <= counter + 1; -- Increment counter
 end if;
 end if;
 end if;
 PB_debounced <= PB_old; -- Update debounced output
 end process;
end Behavioral; 

