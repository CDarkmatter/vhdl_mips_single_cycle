library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.mips_package.all;

entity tb_phase1_datapath is
end entity;

architecture sim of tb_phase1_datapath is
    signal clk          : STD_LOGIC                     := '0';
    signal reset        : STD_LOGIC                     := '0';
    signal instr        : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal aluoperation : STD_LOGIC_VECTOR(3 downto 0)  := (others => '0');
    signal regwrite     : STD_LOGIC                     := '0';
    signal zero         : STD_LOGIC;
    signal aluout       : STD_LOGIC_VECTOR(31 downto 0);
begin
    uut: entity work.phase1_datapath
        port map (
            clk          => clk,
            reset        => reset,
            instr        => instr,
            aluoperation => aluoperation,
            regwrite     => regwrite,
            zero         => zero,
            aluout       => aluout
        );

    clk_process: process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    stim_process: process
    begin
        reset        <= '1';
        regwrite     <= '0';
        aluoperation <= "0010";
        instr        <= (others => '0');
        wait for 20 ns;

        reset <= '0';
        wait for 10 ns;

        instr        <= "00000000000000000100000000100111";
        aluoperation <= "1100";
        regwrite     <= '1';
        wait for 10 ns;

        instr        <= "00000000000010000100100000100010";
        aluoperation <= "0110";
        regwrite     <= '1';
        wait for 10 ns;

        instr        <= "00000001001010010101000000100000";
        aluoperation <= "0010";
        regwrite     <= '1';
        wait for 10 ns;

        instr        <= "00000001001010100001000000100000";
        aluoperation <= "0010";
        regwrite     <= '1';
        wait for 10 ns;

        instr        <= "00000001010010100101100000100000";
        aluoperation <= "0010";
        regwrite     <= '1';
        wait for 10 ns;

        instr        <= "00000001011010110110000000100000";
        aluoperation <= "0010";
        regwrite     <= '1';
        wait for 10 ns;

        instr        <= "00000001100010100000100000100000";
        aluoperation <= "0010";
        regwrite     <= '1';
        wait for 10 ns;

        instr        <= "00000000010000110001100000100000";
        aluoperation <= "0010";
        regwrite     <= '1';
        wait for 10 ns;

        instr        <= "00000000010000110010000000100010";
        aluoperation <= "0110";
        regwrite     <= '1';
        wait for 10 ns;

        instr        <= "00000000010000110010100000100100";
        aluoperation <= "0000";
        regwrite     <= '1';
        wait for 10 ns;

        instr        <= "00000000010000110011000000100101";
        aluoperation <= "0001";
        regwrite     <= '1';
        wait for 10 ns;

        instr        <= "00000000010000110011100000101010";
        aluoperation <= "0111";
        regwrite     <= '1';
        wait for 10 ns;

        instr        <= "00000000011000110100000000100010";
        aluoperation <= "0110";
        regwrite     <= '0';
        wait for 10 ns;

        regwrite <= '0';
        wait;
    end process;
end architecture;
--limit to 170ns
