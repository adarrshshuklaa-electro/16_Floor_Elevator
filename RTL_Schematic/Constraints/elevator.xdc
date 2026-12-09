create_clock -period 10.000 -name clk [get_ports clk]

set_load 5.000 [all_outputs]
set_property LOAD 5 [get_ports door_open]
set_property LOAD 5 [get_ports move_down]
set_property LOAD 5 [get_ports move_up]
