library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity topo is
  port (
    clk           : in  std_logic;
    rst           : in  std_logic;

    input_value   : in  std_logic_vector(15 downto 0); 
    root_value    : out std_logic_vector(15 downto 0); 
    done          : out std_logic                     
  );
end entity;


architecture rtl of topo is


  signal zero_flag         : std_logic;
  signal square_input   : std_logic;

  signal en_root, en_sum, en_square : std_logic;
  signal sel_mux1_0, sel_mux1_1, sel_mux0 : std_logic;

begin

  u_datapath: entity work.datapath
    port map (
      clk 	      => clk,
      rst	      => rst,
      input_data      => input_value,
      root_out        => root_value,

      en_root         => en_root,
      en_sum          => en_sum,
      en_square       => en_square,

      sel_mux1_0      => sel_mux1_0,
      sel_mux1_1      => sel_mux1_1,
      sel_mux0        => sel_mux0,

      zero            => zero_flag,
      square_input    => square_input
    );


  u_controlpath: entity work.controlpath
    port map (
      clk             => clk,
      rst             => rst,
      
      zero            => zero_flag,
      square_input    => square_input,

      en_root         => en_root,
      en_sum          => en_sum,
      en_square       => en_square,

      sel_mux1_0      => sel_mux1_0,
      sel_mux1_1      => sel_mux1_1,
      sel_mux0        => sel_mux0,

      done            => done
    );

end architecture;
