library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity CountdownTimer_tb is
end CountdownTimer_tb;

architecture Behavioral of CountdownTimer_tb is
 component CountdownTimer is
 Port (
 clk : in std_logic;
 set : in std_logic;
 InitValue1 : in std_logic_vector(3 downto 0);
 InitValue0 : in std_logic_vector(3 downto 0);
 Digit1 : out std_logic_vector(3 downto 0);
 Digit0 : out std_logic_vector(3 downto 0);
 Timer_Done : out std_logic
 );
 end component;
 signal clk : std_logic := '0';
 signal set : std_logic := '0';
 signal InitValue1 : std_logic_vector(3 downto 0) := "0010";
 signal InitValue0 : std_logic_vector(3 downto 0) := "0000";
 signal Digit1 : std_logic_vector(3 downto 0);
 signal Digit0 : std_logic_vector(3 downto 0);
 signal Timer_Done : std_logic;
begin
 uut: CountdownTimer
 Port map (
 clk => clk,
 set => set,
 InitValue1 => InitValue1,
 InitValue0 => InitValue0,
 Digit1 => Digit1,
 Digit0 => Digit0,
 Timer_Done => Timer_Done
 );
 clock_process: process
 begin
 clk <= '0';
 wait for 2 ns;
 clk <= '1';
 wait for 2 ns;
 end process;
 semulus_process: process
 begin
 set <= '0';
 wait for 4 ns;
 InitValue1 <= "0011";
 InitValue0 <= "0000";
 set <= '1';
 wait for 10 ns;
 set <= '0';
 wait for 80 ns;
 assert Timer_Done = '1' ;
 wait for 160 ns;
 end process;
end Behavioral;