library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.NUMERIC_STD.all;

entity alu is
    generic (
        WIDTH      : NATURAL := 32
    );
    port (
        data1, data2   : in STD_LOGIC_VECTOR(WIDTH - 1 downto 0);
        aluop          : in STD_LOGIC_VECTOR(3 downto 0);
        dataout        : out STD_LOGIC_VECTOR(WIDTH - 1 downto 0);
        zflag          : out STD_LOGIC
    );
end alu;

architecture behavior of alu is
    signal result : STD_LOGIC_VECTOR(WIDTH - 1 downto 0) := (others => '0'); --for compatibality with oledr standards
begin
    process(data1, data2, aluop)
    begin
        result <= (others => '0');
        case aluop is
            when "0000" =>
                result <= data1 AND data2;
            when "0001" =>
                result <= data1 OR data2;
            when "0010" =>
                result <= STD_LOGIC_VECTOR(signed(data1) + signed(data2));
            when "0110" =>
                result <= STD_LOGIC_VECTOR(signed(data1) - signed(data2));
            when "1100" =>
                result <= data1 NOR data2;
            when "0111" =>
                if signed(data1) < signed(data2) then
                    result <= (0=>'1', others => '0');
                else
                    result <= (others => '0');
                end if;
            when others =>
                result <= (others => '0');
        end case;
    end process;
    dataout <= result;
    zflag <= '1' when unsigned(result) = 0 else '0';
end architecture;