# Compile
vlog -sv list.svh +incdir+C:/uvm-1.2/src

# Optimize with coverage
vopt work.top +cover=fcbest -o consec_n_wr_rd_test_result

# Simulation
vsim -novopt -assertdebug -suppress 12110 \
top \
-sv_lib C:/questasim64_2024.1/uvm-1.2/win64/uvm_dpi \
+UVM_TESTNAME=consec_n_wr_rd_test

# Save coverage
coverage save -onexit consec_n_wr_rd_test.ucdb

# Waves
add wave -position insertpoint sim:/top/pif/*

# Run simulation
run -all
