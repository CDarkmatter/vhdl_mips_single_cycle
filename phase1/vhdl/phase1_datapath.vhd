library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.NUMERIC_STD.all;
use work.mips_package.all;

entity phase1_datapath is 
    generic (
        WIDTH      : NATURAL := 32;
        SEL_WIDTH  : NATURAL := 5
    );
    port (
        clk, reset      : in STD_LOGIC; --what's reset for? we don't have reset in register_file; should I write one?
        instr           : in STD_LOGIC_VECTOR(WIDTH - 1 downto 0);
        aluoperation    : in STD_LOGIC_VECTOR(3 downto 0);
        regwrite        : in STD_LOGIC;
        zero            : out STD_LOGIC;
        aluout          : buffer STD_LOGIC_VECTOR(WIDTH - 1 downto 0)
    );
end entity;

architecture structure of phase1_datapath is
    signal alu_result : std_logic_vector(WIDTH - 1 downto 0) := (others => '0'); --cleaner, buffers tend to be quircky!
    signal reg_to_alu1 : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');
    signal reg_to_alu2 : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');
    
begin
    U_ALU: alu
     generic map(
        WIDTH => WIDTH
    )
     port map(
        data1 => reg_to_alu1,
        data2 => reg_to_alu2,
        aluop => aluoperation,
        dataout => alu_result,
        zflag => zero
    );
    U_reg_file: register_file
     generic map(
        WIDTH => WIDTH,
        SEL_WIDTH => SEL_WIDTH
    )
     port map(
        read_sel1 => instr(25 downto 21), --rs
        read_sel2 => instr(20 downto 16), --rt
        write_sel => instr(15 downto 11), --rd
        write_ena => regwrite,
        clk => clk,
        reset => reset,
        write_data => alu_result,
        data1 => reg_to_alu1,
        data2 => reg_to_alu2
    );
    aluout <= alu_result;
end architecture;