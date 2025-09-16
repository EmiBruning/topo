library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity topo_tb is
end entity;

architecture sim of topo_tb is

  component topo is
    port (
      clk           : in  std_logic;
      rst           : in  std_logic;
      input_value   : in  std_logic_vector(15 downto 0);
      root_value    : out std_logic_vector(15 downto 0);
      done          : out std_logic
    );
  end component;

  constant WIDTH      : integer := 16;
  constant CLK_PERIOD : time := 10 ns;

  signal clk       : std_logic := '0';
  signal rst       : std_logic := '1';
  signal input_val : std_logic_vector(WIDTH-1 downto 0);
  signal root_val  : std_logic_vector(WIDTH-1 downto 0);
  signal done      : std_logic;

  signal cycle_count : integer := 0;

begin

  DUV: topo
    port map (
      clk         => clk,
      rst         => rst,
      input_value => input_val,
      root_value  => root_val,
      done        => done
    );

  -- Processo de gera��o de Clock
  clk_process : process
  begin
    while true loop
      clk <= '0';
      wait for CLK_PERIOD/2;
      clk <= '1';
      wait for CLK_PERIOD/2;
    end loop;
  end process;

  -- Contador de ciclos
  count_proc : process(clk, rst)
  begin
    if rst = '0' then
      cycle_count <= 0;
    elsif rising_edge(clk) and done = '0' then
      cycle_count <= cycle_count + 1;
    end if;
  end process;


  stim_proc : process
  begin
    input_val <= std_logic_vector(to_unsigned(400, WIDTH));

    rst <= '0';
    wait for 2 * CLK_PERIOD;
    rst <= '1';
    wait for CLK_PERIOD;  

    report "--- Iniciando Teste de Raiz ---" severity note;  
    wait until done = '1';
  end process;

end architecture;
