sim:
	iverilog -g2012 -o /tmp/basics.vvp rtl/*.v tb/tb_basics.v && vvp /tmp/basics.vvp
