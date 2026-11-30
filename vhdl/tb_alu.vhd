library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_alu is
end tb_alu;

architecture sim of tb_alu is
    signal data1   : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal data2   : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal aluop   : STD_LOGIC_VECTOR(3 downto 0)  := (others => '0');
    signal dataout : STD_LOGIC_VECTOR(31 downto 0);
    signal zflag   : STD_LOGIC;
begin
    uut: entity work.alu
        port map (
            data1   => data1,
            data2   => data2,
            aluop   => aluop,
            dataout => dataout,
            zflag   => zflag
        );

    stim_proc: process
    begin
        data1 <= x"0000000A";
        data2 <= x"00000003";
        aluop <= "0010";
        wait for 10 ns;

        aluop <= "0110";
        wait for 10 ns;

        aluop <= "0000";
        wait for 10 ns;

        aluop <= "0001";
        wait for 10 ns;

        aluop <= "1100";
        wait for 10 ns;

        aluop <= "0111";
        wait for 10 ns;

        data1 <= x"00000005";
        data2 <= x"00000005";
        aluop <= "0110";
        wait for 10 ns;

        wait;
    end process;
end architecture;