SIM     = iverilog
RUN     = vvp
WAVE    = gtkwave
TOP     = alu_tb

all: sim

sim:
	$(SIM) -o $(TOP).out alu.v alu_tb.v
	$(RUN) $(TOP).out

wave:
	$(WAVE) alu.vcd &

synth:
	yosys -p "read_verilog alu.v; hierarchy -check -top alu; proc; opt; techmap; opt; write_verilog alu_synth.v; stat"

clean:
	rm -f *.out *.vcd alu_synth.v