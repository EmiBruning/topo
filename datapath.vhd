-- datapath.vhd

library ieee;
  use ieee.std_logic_1164.all;
  use ieee.numeric_std.all;
   use	ieee.std_logic_1164.STD_LOGIC;


-- pacotes 

library work;
  use work.gen_reg_package.all;
  use work.mux_package.all;
  use work.Adder_package.all;
  use work.AddSub_package.all;

entity datapath is

  generic (
    WIDTH : integer := 16
  );
  port (
    clk, rst   : in  std_logic;

    -- Enables dos registradores
    en_root    : in  std_logic;
    en_sum     : in  std_logic;
    en_square  : in  std_logic;


    -- Sele es dos MUXes

    sel_mux1_0     : in std_logic;          
    sel_mux1_1     : in std_logic;          
    sel_mux0      : in std_logic;      
   
    -- Dados
    input_data    : in  std_logic_vector(WIDTH-1 downto 0);

    -- Sa das
    root_out       : out std_logic_vector(WIDTH-1 downto 0);
    zero         : out std_logic;
    square_input     : out std_logic

  );

end entity;

architecture rtl of datapath is

  -- Registradores
  signal root_d : std_logic_vector(WIDTH-1 downto 0) := (others => '0');
  signal sum_d : std_logic_vector(WIDTH-1 downto 0) := (others => '0');
  signal square_d : std_logic_vector(WIDTH-1 downto 0) := (others => '0');

  -- Sinais de sa da dos registradore
  signal root_q : std_logic_vector(WIDTH-1 downto 0) := (others => '0');
  signal sum_q : std_logic_vector(WIDTH-1 downto 0) := (others => '0');
  signal square_q : std_logic_vector(WIDTH-1 downto 0) := (others => '0');

  signal mux1_out  : std_logic_vector(WIDTH-1 downto 0); 
  signal mux2_out  : std_logic_vector(WIDTH-1 downto 0); 
  signal mux0_out  : std_logic_vector(WIDTH-1 downto 0); 
	
   signal add1_out   : std_logic_vector(WIDTH-1 downto 0);
   signal add2_out   : std_logic_vector(WIDTH-1 downto 0);
   signal sub_out   : std_logic_vector(WIDTH-1 downto 0);


   signal diff : std_logic := '0';
	
begin

  ------------------------------------------------------------
  -- MUX
  ------------------------------------------------------------

 
  u_mux0 : mux_2_1
    generic map (DATA_WIDTH => WIDTH)
    port map (
      A0=> root_q,
      A1=> sum_q,
      s0=> sel_mux0,
      result => mux0_out
     );
   sum_d <= mux0_out;

  
  u_mux2 :  mux_3_1
    generic map (DATA_WIDTH => WIDTH)
    port map (
      A0=> square_q,
      A1=> "0000000000000001",
	   A2=> "0000000000000010",
      s0=> sel_mux1_0,
	   s1=> sel_mux1_1,
      result => mux1_out
    );

  ------------------------------------------------------------
  -- ULA (Add/Sub) 
  ------------------------------------------------------------

	adder1 : adder port map(mux0_out, mux1_out, '0', add1_out, open);
	root_d <= add1_out;
   sum_d <= add1_out;
   square_d <= add1_out;

   u_alu_sub : AddSub
    generic map (ADDSUB_WIDTH => WIDTH)
    port map (
      input0=> input_data,
      input1=> add1_out,
      carry_in=> '0',
      ctrl=> '1',     -- 0 = soma, 1 = subtração
      result=> sub_out, 
      carry_out=> diff 

    );

  ------------------------------------------------------------
  -- REGISTRADORES
  ------------------------------------------------------------

  u_reg_root : gen_reg
    generic map (REG_WIDTH => WIDTH)
    port map (

      datain=> root_d, 
      set=> '1', --- set em 1
      reset=> rst, -- reset negado
      enable => en_root,
      clock=> clk,
      dataout=> root_q
    );


  u_reg_sum : gen_reg
    generic map (REG_WIDTH => WIDTH)
    port map (
      datain => sum_d,
      set=> '1',
      reset=> rst,
      enable=> en_sum,
      clock=> clk,
      dataout=> sum_q
    );

  u_reg_square : gen_reg
    generic map(REG_WIDTH => WIDTH)
	port map (
		datain => square_d, 
 		set=> '1',
		reset=> rst,
		enable=> en_square,
		clock=> clk,
		dataout=> square_q
	);

  ------------------------------------------------------------
  -- Sinais de sa da
  ------------------------------------------------------------

   root_out <= root_q;
   square_input <= diff;
   zero <= '1' when input_data = (input_data'range => '0') else '0';

end architecture;