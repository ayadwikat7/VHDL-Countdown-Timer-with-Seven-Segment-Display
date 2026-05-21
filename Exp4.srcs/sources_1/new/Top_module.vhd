----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/23/2025 06:41:57 PM
-- Design Name: 
-- Module Name: Top_module - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: Top-level module for traffic light controller with timer display.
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
-- use IEEE.NUMERIC_STD.ALL; -- Uncomment if needed

entity Top_module is
    Port ( 
        clk            : in  STD_LOGIC;
        reset          : in  STD_LOGIC;
        s              : in  STD_LOGIC;
        R              : out STD_LOGIC;
        Y              : out STD_LOGIC;
        G              : out STD_LOGIC;
        Seven_Seg_Code : out STD_LOGIC_VECTOR (6 downto 0);
        C              : out STD_LOGIC
    );
end Top_module;

architecture Behavioral of Top_module is

    -- Debouncer Component
    component PBDebouncer is
        Port (
            CLK          : in  std_logic;
            PB           : in  std_logic;
            PB_debounced : out std_logic
        );
    end component;

    -- ASM Controller
    component ASM is
        Port (
            clk, reset, s   : in  STD_LOGIC;
            Timer_Done      : in  STD_LOGIC;
            set, R, Y, G    : out STD_LOGIC;
            TimerDigit0     : out STD_LOGIC_VECTOR(3 downto 0);
            TimerDigit1     : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    -- Countdown Timer
    component CountdownTimer is
        Port (
            clk         : in  std_logic;
            set         : in  std_logic;
            InitValue1  : in  std_logic_vector(3 downto 0);
            InitValue0  : in  std_logic_vector(3 downto 0);
            Digit1      : out std_logic_vector(3 downto 0);
            Digit0      : out std_logic_vector(3 downto 0);
            Timer_Done  : out std_logic
        );
    end component;

    -- Clock Divider
    component Divider is
        Port (
            CLK_IN  : in  STD_LOGIC;
            CLK_OUT : out STD_LOGIC
        );
    end component;

    -- BCD Mux
    component Time_Mux is
        Port (
            CLK       : in  std_logic;
            Digit0    : in  std_logic_vector(3 downto 0);
            Digit1    : in  std_logic_vector(3 downto 0);
            BCD_Value : out std_logic_vector(3 downto 0);
            DigSelect : out std_logic
        );
    end component;

    -- BCD to 7-Segment Decoder
    component BCD_To_SevenSeg is
        Port (
            BCD : in  std_logic_vector(3 downto 0);
            AA  : out std_logic;
            AB  : out std_logic;
            AC  : out std_logic;
            AD  : out std_logic;
            AE  : out std_logic;
            AF  : out std_logic;
            AG  : out std_logic
        );
    end component;

    -- Internal signals
    signal PB_debounced_S      : std_logic;
    signal PB_debounced_RESET  : std_logic;
    signal Timer_Done          : std_logic;
    signal setOUT_ASM          : std_logic;
    signal clk_out_divider     : std_logic;

    signal Timer_Digit0        : std_logic_vector(3 downto 0);
    signal Timer_Digit1        : std_logic_vector(3 downto 0);
    signal Digit0              : std_logic_vector(3 downto 0);
    signal Digit1              : std_logic_vector(3 downto 0);
    signal BCD_Value_TimeMux   : std_logic_vector(3 downto 0);

begin

    -- Debounce input buttons
    dp_S     : PBDebouncer port map(clk, s,     PB_debounced_S);
    dp_RESET : PBDebouncer port map(clk, reset, PB_debounced_RESET);

    -- ASM logic controller
    asm1 : ASM port map(
        clk             => clk,
        reset           => PB_debounced_RESET,
        s               => PB_debounced_S,
        Timer_Done      => Timer_Done,
        set             => setOUT_ASM,
        R               => R,
        Y               => Y,
        G               => G,
        TimerDigit0     => Timer_Digit0,
        TimerDigit1     => Timer_Digit1
    );

    -- Clock divider for timer and display
    clkdiv : Divider port map(
        CLK_IN  => clk,
        CLK_OUT => clk_out_divider
    );

    -- Countdown timer logic
    CounterDown : CountdownTimer port map(
        clk        => clk_out_divider,
        set        => setOUT_ASM,
        InitValue1 => Timer_Digit1,
        InitValue0 => Timer_Digit0,
        Digit1     => Digit1,
        Digit0     => Digit0,
        Timer_Done => Timer_Done
    );

    -- Time multiplexer for display
    TimeMux : Time_Mux port map(
        CLK       => clk,
        Digit0    => Digit0,
        Digit1    => Digit1,
        BCD_Value => BCD_Value_TimeMux,
        DigSelect => C
    );

    -- BCD to 7-segment display
    BCDseg : BCD_To_SevenSeg port map(
        BCD => BCD_Value_TimeMux,
        AA  => Seven_Seg_Code(6),
        AB  => Seven_Seg_Code(5),
        AC  => Seven_Seg_Code(4),
        AD  => Seven_Seg_Code(3),
        AE  => Seven_Seg_Code(2),
        AF  => Seven_Seg_Code(1),
        AG  => Seven_Seg_Code(0)
    );

end Behavioral;
