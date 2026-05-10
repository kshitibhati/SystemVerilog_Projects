#Makefile

RTL=../RTL/fifo_sv.v  
ENV=../ENV/interface.sv
TEST=../TEST/fifo_pkg.sv ../TEST/fifo_test.sv
TEST1=../TEST/small_test.sv
TEST2= ../TEST/big_test.sv
TOP=../TOP/fifo_top.sv

INC= +incdir+../ENV/ +incdir+../TEST/ 

TOP_NAME=fifo_top

lib:
	vlib work
	
comp:
	vlog  $(ENV) $(RTL) $(TEST) $(TOP)  $(INC)
	
sim:
	vsim -novopt $(TOP_NAME)
cov:
	vlog -coveropt 3 +cover +acc ../RTL/fifo_sv.v ../ENV/interface.sv ../TEST/fifo_pkg.sv ../TEST/fifo_test.sv ../TOP/fifo_top.sv +incdir+../ENV/ +incdir+../TEST/
	
cmd:
	vsim -novopt $(TOP_NAME) -c -do "run -all; exit"
	
cmd1:
	vsim -coverage -vopt fifo_top -c -do "coverage save -onexit -directive -cvg -codeall fifo_fun_cov1; run -all;exit" +SMALL_TEST
	vcover report -html fifo_fun_cov1
cmd2:
	vsim -coverage -vopt fifo_top -c -do "coverage save -onexit -directive -cvg -codeall fifo_fun_cov2; run -all;exit" +BIG_TEST
	vcover report -html fifo_fun_cov2
merge: 
		vcover merge xiti_cov fifo_fun_cov1 fifo_fun_cov2 
		
cmd3:
	vcover report -html xiti_cov 		
run_all: lib comp sim
run_cmd: lib comp cmd

TEST1: cmd1

TEST2: cmd2

regress: TEST1 TEST2 report


