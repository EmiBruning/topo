--------------------------------------------------------------------------
-- Entidades Multiplexadores
--------------------------------------------------------------------------


library ieee;
	use ieee.std_logic_1164.all;

package mux_package is


component mux_2_1 is
  generic(DATA_WIDTH : INTEGER := 32);
  port(
        A0  : in std_logic_vector(DATA_WIDTH - 1 downto 0);
        A1  : in std_logic_vector(DATA_WIDTH - 1 downto 0);
        s0  : in std_logic;
        result  : out std_logic_vector(DATA_WIDTH - 1 downto 0)
      );
end component;

  component mux_3_1 is
    generic(DATA_WIDTH : INTEGER := 32);
    port(
      A0, A1, A2     : in  std_logic_vector(DATA_WIDTH - 1 downto 0);
      s0, s1         : in  std_logic;
      result         : out std_logic_vector(DATA_WIDTH - 1 downto 0)
    );
  end component;


end mux_package;

library ieee;
	use ieee.std_logic_1164.all;
	use ieee.std_logic_unsigned.all;


library ieee;
	use ieee.std_logic_1164.all;        
	use ieee.std_logic_unsigned.all;

entity mux_2_1 is
  generic(DATA_WIDTH : INTEGER := 32);
  port(
        A0  : in std_logic_vector(DATA_WIDTH - 1 downto 0);
        A1  : in std_logic_vector(DATA_WIDTH - 1 downto 0);
        s0  : in std_logic;
        result  : out std_logic_vector(DATA_WIDTH - 1 downto 0)
      );
end mux_2_1;

architecture dataflow of mux_2_1 is
signal sel : std_logic_vector(DATA_WIDTH - 1 downto 0);
begin
   process(A0,A1,s0)
   begin
	if s0 = '0' then
		sel <= A0;
	elsif s0 = '1' then
		sel <= A1;
	end if;
   end process;
    result <= sel;
END dataflow;

library ieee;
	use ieee.std_logic_1164.all;
	use ieee.std_logic_unsigned.all;


library ieee;
	use ieee.std_logic_1164.all;        
	use ieee.std_logic_unsigned.all;
entity mux_3_1 is
  generic(DATA_WIDTH : INTEGER := 32);
  port(
    A0, A1, A2     : in  std_logic_vector(DATA_WIDTH - 1 downto 0);
    s0, s1         : in  std_logic;
    result         : out std_logic_vector(DATA_WIDTH - 1 downto 0)
  );
end entity mux_3_1;

architecture behavioral of mux_3_1 is

  -- Sinal para concatenar os bits de seleção e usar em uma instrução with-select
  signal sel_vec : std_logic_vector(1 downto 0);

begin
  
  -- Concatena os bits de seleção s1 e s0
  sel_vec <= s1 & s0;
  
  -- Lógica do multiplexador usando uma declaração 'with-select'
  with sel_vec select
    result <= A0 when "00",
              A1 when "01",
              A2 when "10",
              (others => 'X') when others; -- 'X' para indicar estado indefinido para a combinação "11"

end architecture behavioral;

