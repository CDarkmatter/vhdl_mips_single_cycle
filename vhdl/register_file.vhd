library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.NUMERIC_STD.all;

entity register_file is
    generic (
        WIDTH      : NATURAL := 32;
        SEL_WIDTH  : NATURAL := 5
    );
    port (
        read_sel1, read_sel2, write_sel : in STD_LOGIC_VECTOR(SEL_WIDTH - 1 downto 0);
        write_ena, reset, clk           : in STD_LOGIC;
        write_data                      : in STD_LOGIC_VECTOR(WIDTH - 1 downto 0);
        data1, data2                    : out STD_LOGIC_VECTOR(WIDTH - 1 downto 0)
    );
end register_file;

architecture behavior of register_file is
    type register_array_t is array(0 to (2**SEL_WIDTH) - 1) of STD_LOGIC_VECTOR(WIDTH - 1 downto 0);
    signal regs : register_array_t := (others => (others => '0')); --signal of every register so I can interact; initially 0
begin
    process(clk, reset)
    begin
        if(reset = '1') then
            regs <= (others => (others => '0'));
        elsif rising_edge(clk) then
            if write_ena = '1' then 
                if to_integer(unsigned(write_sel)) /= 0 then
                    regs(to_integer(unsigned(write_sel))) <= write_data;
                end if;
            end if;
        end if;
    end process;
    data1 <= regs(to_integer(unsigned(read_sel1)));
    data2 <= regs(to_integer(unsigned(read_sel2)));
end architecture;