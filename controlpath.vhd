library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity controlpath is
  port (
    clk, rst   : in  std_logic;
    zero       : in  std_logic; 
    square_input : in std_logic;

    en_root    : out std_logic;
    en_sum     : out std_logic;
    en_square  : out std_logic;

    sel_mux1_0    : out std_logic;
    sel_mux1_1    : out std_logic;
    sel_mux0      : out std_logic;

    done          : out std_logic
  );
end entity;

architecture fsm of controlpath is

  type state_type is (S0, S1, S2, S3, S4);
  signal state, next_state : state_type;

begin

  ---------------------------------------------------------
  -- Registrador de estado
  ---------------------------------------------------------
  process(clk, rst)
  begin
    if rst = '0' then
      state <= S0;
    elsif rising_edge(clk) then
      state <= next_state;
    end if;
  end process;

  ---------------------------------------------------------
  -- L�gica de transi��o de estados
  ---------------------------------------------------------
  process(state, zero, square_input)
  begin
    case state is
      when S0 =>
        if zero = '1' then
          next_state <= S4;
        else
          next_state <= S1;
        end if;

      when S1 =>
        if square_input = '1' then
          next_state <= S4;
        else
          next_state <= S2;
        end if;

      when S2 =>
          next_state <= S3;

      when S3 =>
        next_state <= S1;

      when S4 =>
        next_state <= S4;

      when others =>
        next_state <= S0;
    end case;
  end process;

  ---------------------------------------------------------
  -- L�gica de sa�da (sinais de controle)
  ---------------------------------------------------------
  process(state)
  begin
    en_root       <= '0';
    en_sum        <= '0';
    en_square     <= '0';
    sel_mux1_0    <= '0';
    sel_mux1_1    <= '0';
    sel_mux0      <= '0';
    done          <= '0';

    case state is
      when S0 =>
        en_sum    <= '1';
        sel_mux0  <= '1';
        sel_mux1_0<= '1';
        sel_mux1_1<= '0';

      when S1 =>
        en_square <= '1';
        sel_mux1_0<= '0';
        sel_mux1_1<= '1';
        sel_mux0  <= '1';
        
      when S2 =>
        en_sum    <= '1';
        sel_mux1_0<= '0';
        sel_mux1_1<= '0';
        sel_mux0  <= '1';  

      when S3 =>
        en_root       <= '1';
        sel_mux0      <= '0';
	      sel_mux1_0    <= '0';
        sel_mux1_1    <= '1';

      when S4 =>
        done <= '1';

      when others =>
        null;
    end case;
  end process;

end architecture;
