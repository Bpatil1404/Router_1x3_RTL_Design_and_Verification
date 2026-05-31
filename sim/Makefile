# ==================================================================================================
# Makefile for UVM Testbench - Router 1X3 (Questa Only)
# ==================================================================================================

SIMULATOR = Questa
RTL       = ../rtl/*
WORK      = work   # library name
SVTB1     = ../tb/router_top.sv
SVTB2     = ../test/router_test_pkg.sv
INC       = +incdir+../tb +incdir+../test +incdir+../src_agt_top +incdir+../dst_agt_top

# Questa Options
VSIMOPT   = -vopt -voptargs=+acc 
VSIMCOV   = -coverage -sva 

# Batch Commands (coverage save per test)
VSIMBATCH1 = -c -do "log -r /* ; coverage save -onexit mem_cov1; run -all; exit"
VSIMBATCH2 = -c -do "log -r /* ; coverage save -onexit mem_cov2; run -all; exit"
VSIMBATCH3 = -c -do "log -r /* ; coverage save -onexit mem_cov3; run -all; exit"
VSIMBATCH4 = -c -do "log -r /* ; coverage save -onexit mem_cov4; run -all; exit"
VSIMBATCH5 = -c -do "log -r /* ; coverage save -onexit mem_cov5; run -all; exit"

# ==================================================================================================
# Default target
# ==================================================================================================
all: regress_Questa

# ==================================================================================================
# Help
# ==================================================================================================
help:
	@echo "==============================================================================================="
	@echo "! USAGE       --  make <target>                                                               !"
	@echo "! clean_Questa   =>  clean the earlier log and intermediate files.                            !"
	@echo "! sv_cmp_Questa  =>  Create library and compile the code.                                     !"
	@echo "! run_test   =>  run router_test                                                       !"
	@echo "! run_test1  =>  run small_pkt_test                                                    !"
	@echo "! run_test2  =>  run medium_pkt_test                                                   !"
	@echo "! run_test3  =>  run big_pkt_test                                                      !"
	@echo "! run_test4  =>  run error_pkt_test                                                    !"
	@echo "! regress_Questa    =>  clean, compile, run all tests, and merge coverage                     !"
	@echo "! report     =>  merge coverage reports and generate HTML                              !"
	@echo "! cov_Questa        =>  open merged coverage HTML in browser                                  !"
	@echo "==============================================================================================="

# ==================================================================================================
# Questa Compilation
# ==================================================================================================
sv_cmp_Questa:
	vlib $(WORK)
	vmap work $(WORK)
	vlog -work $(WORK) $(RTL) $(INC) $(SVTB2) $(SVTB1)

# ==================================================================================================
# Questa Simulation Runs
# ==================================================================================================
run_test: sv_cmp_Questa
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1) -wlf wave_file1.wlf -l test1.log -sv_seed random work.top
	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov1

run_test1: sv_cmp_Questa
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH2) -wlf wave_file2.wlf -l test2.log -sv_seed random work.top +UVM_TESTNAME=source_small_pkt_test
	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov2

run_test2: sv_cmp_Questa
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH3) -wlf wave_file3.wlf -l test3.log -sv_seed random work.top +UVM_TESTNAME=source_medium_pkt_test
	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov3

run_test3: sv_cmp_Questa
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH4) -wlf wave_file4.wlf -l test4.log -sv_seed random work.top +UVM_TESTNAME=source_big_pkt_test
	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov4

run_test4: sv_cmp_Questa
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH5) -wlf wave_file5.wlf -l test5.log -sv_seed random work.top +UVM_TESTNAME=source_err_pkt_test
	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov5

# ==================================================================================================
# Coverage Merge and Report
# ==================================================================================================
report:
	vcover merge mem_cov mem_cov1 mem_cov2 mem_cov3 mem_cov4 mem_cov5
	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov

cov_Questa:
	firefox covhtmlreport/index.html &

# ==================================================================================================
# Regression (all tests + report)
# ==================================================================================================
regress_Questa: clean_Questa run_test_Questa run_test1_Questa run_test2_Questa run_test3_Questa run_test4_Questa report_Questa cov_Questa

# ==================================================================================================
# Clean
# ==================================================================================================
clean:
	rm -rf transcript* *log* fcover* covhtml* mem_cov* *.wlf modelsim.ini work
	clear

