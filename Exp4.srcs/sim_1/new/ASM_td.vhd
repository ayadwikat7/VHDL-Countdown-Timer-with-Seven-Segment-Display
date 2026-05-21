----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/23/2025 04:53:29 PM
-- Design Name: 
-- Module Name: ASM_td - Behavioral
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
entity ASM_tb is
end ASM_tb ;
architecture Behavioral of ASM_tb is
 component ASM Port ( clk : in STD_LOGIC;
 reset : in STD_LOGIC;
 s : in STD_LOGIC;
 Timer_Done : in STD_LOGIC;
 R : out STD_LOGIC;
 Y : out STD_LOGIC;
 G : out STD_LOGIC;
 set : out STD_LOGIC;
 TimerDigit0 : out STD_LOGIC_VECTOR (3 downto 0);
 TimerDigit1 : out STD_LOGIC_VECTOR (3 downto 0));
end component ;
signal clk,reset,s,Timer_Done,R,G,Y,set:std_logic;
signal TimerDigit0,TimerDigit1: std_logic_vector (3 downto 0);
constant clk_period : Ɵme := 4 ns;
begin
uut : ASM
port map (clk,reset,s,Timer_Done,R,y,G,set,TimerDigit0,TimerDigit1);
process begin
clk<= '0';
wait for clk_period/2;
clk<= '1';
wait for clk_period/2;
end process;
process begin
s<='0';
reset<='1';
wait for 5*clk_period;
reset<='0';
s<='1';
wait for clk_period*2;
s<='0';
wait for clk_period;
for i in 0 to 4 loop
 Timer_Done<='0';
 wait for 20*clk_period;
 Timer_Done<='1';
 wait for clk_period;
 Timer_Done<='0';
 wait for 3*clk_period;
 Timer_Done<='1';
 wait for clk_period;
 Timer_Done<='0';
 wait for 20*clk_period;
 Timer_Done<='1';
 wait for clk_period;
 Timer_Done<='0';
 wait for 3*clk_period;
 Timer_Done<='1';
 wait for clk_period;
end loop;
end process;
end Behavioral; 
