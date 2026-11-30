library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_register_file is
end entity;

architecture sim of tb_register_file is
    signal read_sel1  : STD_LOGIC_VECTOR(4 downto 0)  := (others => '0');
    signal read_sel2  : STD_LOGIC_VECTOR(4 downto 0)  := (others => '0');
    signal write_sel  : STD_LOGIC_VECTOR(4 downto 0)  := (others => '0');
    signal write_ena  : STD_LOGIC                     := '0';
    signal reset      : STD_LOGIC                     := '0';
    signal clk        : STD_LOGIC                     := '0';
    signal write_data : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal data1      : STD_LOGIC_VECTOR(31 downto 0);
    signal data2      : STD_LOGIC_VECTOR(31 downto 0);
begin
    uut : entity work.register_file
        port map (
            read_sel1  => read_sel1,
            read_sel2  => read_sel2,
            write_sel  => write_sel,
            write_ena  => write_ena,
            reset      => reset,
            clk        => clk,
            write_data => write_data,
            data1      => data1,
            data2      => data2
        );

    clk_proc : process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    stim_proc : process
    begin
        reset <= '1';
        wait for 10 ns;
        reset <= '0';
        wait for 10 ns;

        write_sel  <= "00001";
        write_data <= x"11223344";
        write_ena  <= '1';
        read_sel1  <= "00001";
        wait for 10 ns;

        write_sel  <= "00010";
        write_data <= x"AABBCCDD";
        read_sel2  <= "00010";
        wait for 10 ns;

        write_ena  <= '0';
        write_data <= x"99999999";
        wait for 10 ns;

        write_sel  <= "00000";
        write_data <= x"DEADBEEF";
        write_ena  <= '1';
        read_sel1  <= "00000";
        wait for 10 ns;

        write_ena  <= '0';
        reset      <= '1';
        read_sel1  <= "00001";
        read_sel2  <= "00010";
        wait for 10 ns;

        reset      <= '0';
        write_sel  <= "11111";
        write_data <= x"55667788";
        write_ena  <= '1';
        read_sel1  <= "11111";
        wait for 10 ns;

        write_ena  <= '0';
        wait;
    end process;
end architecture;
-- total 80ns, set ghdl to stop sim at 100ns
