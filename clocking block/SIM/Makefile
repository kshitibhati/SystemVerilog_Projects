#Makefile

RTL=../RTL/dff.sv  
ENV=../ENV/interface.sv 
TEST_banch=../TEST/test.sv 
DRIVER = ../DRIVER/driver.sv
TOP=../TOP/top.sv
INC= +incdir+../ENV/ +incdir+../TEST/  

TOP_NAME=top 
lib:
	vlib work
	
comp:
	vlog $(RTL) $(ENV) $(TEST_banch) $(DRIVER) $(TOP) $(INC)
	
sim:
	vsim -novopt $(TOP_NAME)
	
cmd:
	vsim -novopt $(TOP_NAME) -c -do "run -all; exit"
	
run_all: lib comp sim
run_cmd: lib comp cmd

TEST1: 
	lib comp cmd +TEST1

