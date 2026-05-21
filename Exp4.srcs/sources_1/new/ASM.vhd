----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/22/2025 11:08:35 PM
-- Design Name: 
-- Module Name: ASM - Behavioral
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

entity ASM is
 Port (
 clk ,reset,s : in STD_LOGIC;
 Timer_Done : in STD_LOGIC;
 set , R, Y, G : out STD_LOGIC;
 TimerDigit0 : out STD_LOGIC_VECTOR(3 downto 0);
 TimerDigit1 : out STD_LOGIC_VECTOR(3 downto 0)
 );
end ASM;
architecture Behavioral of ASM is
 type state_type is (T0, T1, T2, T3, T4, T5, T6, T7, T8);
 signal current_state, next_state : state_type;
 -- Internal signals for outputs
 signal set_reg : STD_LOGIC;
 signal R_reg, Y_reg, G_reg : STD_LOGIC;
 signal TimerDigit0_reg : STD_LOGIC_VECTOR(3 downto 0);
 signal TimerDigit1_reg : STD_LOGIC_VECTOR(3 downto 0);
begin
 -- Output assignments
 set <= set_reg;
 R <= R_reg;
 Y <= Y_reg;
 G <= G_reg;
 TimerDigit0 <= TimerDigit0_reg;
 TimerDigit1 <= TimerDigit1_reg;
 -- process 1: State register
 state_register : process(clk, reset)
 begin
 if reset = '1' then
 current_state <= T0;
 elsif rising_edge(clk) then
 current_state <= next_state;
 end if;
 end process;
 -- process 2: Next state logic
 next_state_process : process(s, current_state, Timer_Done)
 begin
 case current_state is
 --T0
 when T0 =>
 if s = '1' then
 next_state <= T1;
 else
 next_state <= T0;
 end if;
 --T1
 when T1 =>
 next_state <= T2;
 --T2
 when T2 =>
 if Timer_Done = '1' then
 next_state <= T3;
 else
 next_state <= T2;
 end if;
 --T3
 when T3 =>
 next_state <= T4;
 --T4
 when T4 =>
 if Timer_Done = '1' then
 next_state <= T5;
 else
 next_state <= T4;
 end if;

 --T5
 when T5 =>
 next_state <= T6;
 --T6
 when T6 =>
 if Timer_Done = '1' then
 next_state <= T7;
 else
 next_state <= T6;
 end if;
 --T7
 when T7 =>
 next_state <= T8;
 --T8
 when T8 =>
 if Timer_Done = '1' then
 next_state <= T1;
 else
 next_state <= T8;
 end if;
 --T9
 when others =>
 next_state <= T0;
 end case;
 end process;
 -- process 3: Output
 output_process : process(clk)
 begin
 if(clk'event and clk = '1') then
 case current_state is
 when T0 =>
 set_reg <= '1';
 R_reg <= '0'; Y_reg <= '0'; G_reg <= '0';
 TimerDigit0_reg <= "0000";
 TimerDigit1_reg <= "0000";
 when T1 =>
 set_reg <= '1';
 R_reg <= '1'; Y_reg <= '0'; G_reg <= '0';
 TimerDigit0_reg <= "0000";
 TimerDigit1_reg <= "0010";


 when T2 =>
 set_reg <= '0';
 when T3 =>
 set_reg <= '1';
 R_reg <= '1'; Y_reg <= '1'; G_reg <= '0';
 TimerDigit0_reg <= "0011";
 TimerDigit1_reg <= "0000";
 when T4 =>
 set_reg <= '0';
 when T5 =>
 set_reg <= '1';
 R_reg <= '0'; Y_reg <= '0'; G_reg <= '1';
 TimerDigit0_reg <= "0000";
 TimerDigit1_reg <= "0010";
 when T6 =>
 set_reg <= '0';
 when T7 =>
 set_reg <= '1';
 R_reg <= '0'; Y_reg <= '1'; G_reg <= '0';
 TimerDigit0_reg <= "0011";
 TimerDigit1_reg <= "0000";


 when T8 =>
 set_reg <= '0';
 when others =>
 set_reg <= '1';
 R_reg <= '1'; Y_reg <= '0'; G_reg <= '0';
 TimerDigit0_reg <= "0000";
 TimerDigit1_reg <= "0010";
 end case;
 end if;
 end process;
end Behavioral;