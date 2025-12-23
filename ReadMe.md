

```shell
verilator --version
verilator --cc alu.sv

# verilator --cc mux_8bit_4to1.sv

ls -l obj_dir/

verilator -Wall --trace -cc alu.sv --exe tb_alu.cpp
```

The --cc parameter here tells Verilator to convert to C++. Verilator also supports conversion to SystemC, which can be done by using --sc, but we will not be using this functionality for now.


Additionally, we’re now using the following extra parameters:

--Wall - turn on all C++ warnings. Not required, but useful when you’re just starting out

--trace - enable waveform tracing

> verilator -Wall --trace -cc alu.sv --exe tb_alu.cpp




To build our executable we do the following:

> make -C obj_dir -f Valu.mk Valu


# Running the testbench 
> ./obj_dir/Valu


# Viewing Verilator waveforms 
> gtkwave waveform.vcd