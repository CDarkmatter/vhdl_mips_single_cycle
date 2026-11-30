library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.NUMERIC_STD.all;

package mips_package is
    component alu is
        generic (
            WIDTH      : NATURAL := 32
        );
        port (
            data1, data2   : in STD_LOGIC_VECTOR(WIDTH - 1 downto 0);
            aluop          : in STD_LOGIC_VECTOR(3 downto 0);
            dataout        : out STD_LOGIC_VECTOR(WIDTH - 1 downto 0);
            zflag          : out STD_LOGIC
        );
    end component;
    component register_file is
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
    end component;
end mips_package;