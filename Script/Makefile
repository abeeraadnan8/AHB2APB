## #####################################
## GLOBAL VARIABLES
## #####################################
WHOAMI := $(shell whoami)
PWD := $(shell pwd)
DATE := $(shell date '+%Y_%m%d_%H%M_%S')
UVM_TRAINING := /home/abeera.adnan/mac_uvm_training/ahb2apb
Design_path := /home/abeera.adnan/mac_uvm_training/ahb2apb/design/nic400_ahb2apb/
TEST_DIR := $(shell pwd)
COMP_DIR := $(UVM_TRAINING)/Verif/Script
UNIQUE_NAME := $(TEST_NAME)_$(shell date +%Y%m%d_%H%M%S)
Waive_file := /home/abeera.adnan/mac_uvm_training/ahb2apb/Verif/Script/waive_file.wvr
DATABASE := ahb2apb_db

AHB_WR   := 1 
AHB_VAR1 := 1
APB_WS   := 1
APB_CYS  := 3
AHB_TR   := 5 
AHB_SZ   := 0
AHB_LEN  := 8
APB_TR   := 500
AHB_ADDR := 4096

## ####################################
## TEST VARIABLES
## ####################################
TEST_NAME := test

# SEED
SEED_NUM := $(shell python3 -c 'from random import randint; print(randint(0, 1000))')
ifeq "$(SEED)" ""
else
  SEED_NUM := $(SEED)
endif

# Build options
BUILD_OPT := vcs
BUILD_OPT := $(BUILD_OPT) +vcs+lic+wait
BUILD_OPT := $(BUILD_OPT) +define+VCS
BUILD_OPT := $(BUILD_OPT) -sverilog
BUILD_OPT := $(BUILD_OPT) -sv_pragma
BUILD_OPT := $(BUILD_OPT) -top tb_ahb2apb
BUILD_OPT := $(BUILD_OPT) -full64
BUILD_OPT := $(BUILD_OPT) -LDFLAGS -Wl,--no-as-needed 
BUILD_OPT := $(BUILD_OPT) -cm line+cond+fsm+tgl+path+branch
BUILD_OPT := $(BUILD_OPT) -lca
BUILD_OPT := $(BUILD_OPT) +v2k
BUILD_OPT := $(BUILD_OPT) -debug_all
BUILD_OPT := $(BUILD_OPT) -Mdirectory=$(COMP_DIR)/csrc
BUILD_OPT := $(BUILD_OPT) -Mupdate
BUILD_OPT := $(BUILD_OPT) +nbaopt
BUILD_OPT := $(BUILD_OPT) -ntb_opts uvm-1.2+dep_check
BUILD_OPT := $(BUILD_OPT) -timescale=1ns/100fs
BUILD_OPT := $(BUILD_OPT) ${VCS_HOME}/etc/uvm-1.2
BUILD_OPT := $(BUILD_OPT) -o ${COMP_DIR}/simv
BUILD_OPT := $(BUILD_OPT) -l $(COMP_DIR)/compile.log

# Include directories and files
BUILD_OPT += +incdir+$(UVM_TRAINING)/Verif/AHB_agent
BUILD_OPT += +incdir+$(UVM_TRAINING)/Verif/APB_agent
BUILD_OPT += +incdir+$(UVM_TRAINING)/Verif/ahb_sequences
BUILD_OPT += +incdir+$(UVM_TRAINING)/Verif/apb_sequence
BUILD_OPT += +incdir+$(UVM_TRAINING)/Verif/Configuration
BUILD_OPT += +incdir+$(UVM_TRAINING)/Verif/Environment                          
BUILD_OPT += +incdir+$(UVM_TRAINING)/Verif/Interface
BUILD_OPT += +incdir+$(UVM_TRAINING)/Verif/Scoreboard
BUILD_OPT += +incdir+$(UVM_TRAINING)/Verif/Sequence_item
BUILD_OPT += +incdir+$(UVM_TRAINING)/Verif/Test
BUILD_OPT += +incdir+$(UVM_TRAINING)/Verif/Testbench
BUILD_OPT += +incdir+$(TEST_DIR)
BUILD_OPT += +incdir+$(Design_path)amib_apb_group0/verilog
BUILD_OPT += +incdir+$(Design_path)asib_ahb_slave/verilog
BUILD_OPT += +incdir+$(Design_path)busmatrix_bm0/verilog
BUILD_OPT += +incdir+$(Design_path)cdc_blocks/verilog
BUILD_OPT += +incdir+$(Design_path)default_slave_ds_1/verilog
BUILD_OPT += +incdir+$(Design_path)ib_ahb_slave_ib/verilog
BUILD_OPT += +incdir+$(Design_path)reg_slice/verilog
BUILD_OPT += +incdir+$(Design_path)nic400/verilog/Axi
BUILD_OPT += +incdir+$(Design_path)nic400/verilog/Ahb
BUILD_OPT += +incdir+$(Design_path)nic400/verilog/AhbPC
BUILD_OPT += +incdir+$(Design_path)nic400/verilog/ApbPC
BUILD_OPT += +incdir+$(Design_path)nic400/verilog/Apb4PC
BUILD_OPT += $(UVM_TRAINING)/Verif/Interface/ahb_intf.sv
BUILD_OPT += $(UVM_TRAINING)/Verif/Interface/apb_intf.sv
BUILD_OPT += $(UVM_TRAINING)/Verif/Packages/pkg.sv
BUILD_OPT += $(UVM_TRAINING)/Verif/Testbench/tb_ahb2apb.sv
BUILD_OPT += $(Design_path)nic400/verilog/nic400_ahb2apb.v
BUILD_OPT += $(Design_path)amib_apb_group0/verilog/nic400_amib_apb_group0_a_gen_ahb2apb.v
BUILD_OPT += $(Design_path)amib_apb_group0/verilog/nic400_amib_apb_group0_ahb2apb.v
BUILD_OPT += $(Design_path)amib_apb_group0/verilog/nic400_amib_apb_group0_apb_m_ahb2apb.v
BUILD_OPT += $(Design_path)amib_apb_group0/verilog/nic400_amib_apb_group0_axi_to_itb_ahb2apb.v
BUILD_OPT += $(Design_path)amib_apb_group0/verilog/nic400_amib_apb_group0_chan_slice_ahb2apb.v
BUILD_OPT += $(Design_path)asib_ahb_slave/verilog/nic400_asib_ahb_slave_ahb2apb.v
BUILD_OPT += $(Design_path)asib_ahb_slave/verilog/nic400_asib_ahb_slave_ahb_ahb2apb.v
BUILD_OPT += $(Design_path)asib_ahb_slave/verilog/nic400_asib_ahb_slave_chan_slice_ahb2apb.v
BUILD_OPT += $(Design_path)asib_ahb_slave/verilog/nic400_asib_ahb_slave_decode_ahb2apb.v
BUILD_OPT += $(Design_path)asib_ahb_slave/verilog/nic400_asib_ahb_slave_itb_ss_cdas_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_add_sel_ml0_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_add_sel_ml1_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_maskcntl_ml0_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_maskcntl_ml1_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_ml_blayer_0_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_ml_build_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_ml_map_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_ml_mlayer_0_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_ml_mlayer_1_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_rd_st_tt_s0_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_rd_wr_arb_0_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_ret_sel_ml0_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_ret_sel_ml1_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_wr_sel_ml0_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_wr_sel_ml1_ahb2apb.v
BUILD_OPT += $(Design_path)busmatrix_bm0/verilog/nic400_bm0_wr_ss_tt_s0_ahb2apb.v
BUILD_OPT += $(Design_path)cdc_blocks/verilog/nic400_cdc_bypass_sync_ahb2apb.v
BUILD_OPT += $(Design_path)cdc_blocks/verilog/nic400_cdc_capt_nosync_ahb2apb.v
BUILD_OPT += $(Design_path)cdc_blocks/verilog/nic400_cdc_capt_sync_ahb2apb.v
BUILD_OPT += $(Design_path)cdc_blocks/verilog/nic400_cdc_comb_and2_ahb2apb.v
BUILD_OPT += $(Design_path)cdc_blocks/verilog/nic400_cdc_comb_mux2_ahb2apb.v
BUILD_OPT += $(Design_path)cdc_blocks/verilog/nic400_cdc_comb_or2_ahb2apb.v
BUILD_OPT += $(Design_path)cdc_blocks/verilog/nic400_cdc_comb_or3_ahb2apb.v
BUILD_OPT += $(Design_path)cdc_blocks/verilog/nic400_cdc_corrupt_gry_ahb2apb.v
BUILD_OPT += $(Design_path)cdc_blocks/verilog/nic400_cdc_launch_gry_ahb2apb.v
BUILD_OPT += $(Design_path)cdc_blocks/verilog/nic400_cdc_random_ahb2apb.v
BUILD_OPT += $(Design_path)default_slave_ds_1/verilog/nic400_default_slave_ds_1_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_a_fifo_rd_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_a_fifo_sync_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_a_fifo_wr_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_a_fifo_wr_mux2_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_a_fifo_wr_mux_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_chan_slice_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_d_fifo_rd_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_d_fifo_sync_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_d_fifo_wr_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_d_fifo_wr_mux2_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_d_fifo_wr_mux_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_downsize_itb_addr_fmt_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_downsize_rd_cam_slice_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_downsize_rd_chan_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_downsize_rd_cntrl_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_downsize_resp_cam_slice_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_downsize_wr_cntrl_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_downsize_wr_merge_buffer_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_downsize_wr_mux_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_downsize_wr_resp_block_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_itb_to_axi_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_maskcntl_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_master_domain_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_slave_domain_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_w_fifo_rd_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_w_fifo_sync_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_w_fifo_wr_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_w_fifo_wr_mux2_ahb2apb.v
BUILD_OPT += $(Design_path)ib_ahb_slave_ib/verilog/nic400_ib_ahb_slave_ib_w_fifo_wr_mux_ahb2apb.v
BUILD_OPT += $(Design_path)nic400/verilog/nic400_cd_hclk_ahb2apb.v
BUILD_OPT += $(Design_path)nic400/verilog/nic400_cd_pclk_ahb2apb.v
BUILD_OPT += $(Design_path)reg_slice/verilog/nic400_ax4_reg_slice_ahb2apb.v
BUILD_OPT += $(Design_path)reg_slice/verilog/nic400_buf_reg_slice_ahb2apb.v
BUILD_OPT += $(Design_path)reg_slice/verilog/nic400_ful_regd_slice_ahb2apb.v
BUILD_OPT += $(Design_path)reg_slice/verilog/nic400_fwd_regd_slice_ahb2apb.v
BUILD_OPT += $(Design_path)reg_slice/verilog/nic400_rd_reg_slice_ahb2apb.v
BUILD_OPT += $(Design_path)reg_slice/verilog/nic400_reg_slice_axi_ahb2apb.v
BUILD_OPT += $(Design_path)reg_slice/verilog/nic400_rev_regd_slice_ahb2apb.v
BUILD_OPT += $(Design_path)reg_slice/verilog/nic400_wr_reg_slice_ahb2apb.v

#Running all Tests
# Test targets with parameters
define RUN_TEST
  @echo "Running test: $(1)"
  make run $(2)
  @echo "Finished test: $(1)"
  @echo "================================="
endef
 
test_01: 
	$(call RUN_TEST, test_01, AHB_VAR1=1 TEST_NAME=test_single_wr AHB_TR=5 APB_TR=50 AHB_SZ=0)
test_02: 
	$(call RUN_TEST, test_02, AHB_VAR1=1 TEST_NAME=test_single_rd AHB_TR=5 APB_TR=50 AHB_SZ=0)



# Optimization options for VCS simulation
VCS_SIM_ARG = +UVM_CONFIG_DB_TRACE    # Enables UVM config database tracing for debugging purposes
SIMV_CMD    = $(COMP_DIR)/simv        # Specifies the simulation executable path

# Simulation options for running the tests
SIM_OPT   := $(SIM_OPT) +UVM_TESTNAME=$(TEST_NAME)   # Sets the UVM test name for simulation
SIM_OPT   := $(SIM_OPT) +UVM_CONFIG_DB_TRACE +UVM_REPORT # Enables UVM config tracing and report generation
SIM_OPT   := $(SIM_OPT) -l $(TEST_NAME).log          # Logs simulation output to a file named after the test
SIM_OPT   := $(SIM_OPT) +ahb_tr=$(AHB_TR)            # Passes AHB transaction type parameter
SIM_OPT   := $(SIM_OPT) +ahb_sz=$(AHB_SZ)            # Passes AHB size parameter
SIM_OPT   := $(SIM_OPT) +ahb_wr_en=$(AHB_WR)         # Passes AHB write enable flag
SIM_OPT   := $(SIM_OPT) +ahb_var1=$(AHB_VAR1)        # Passes custom AHB variable for simulation
SIM_OPT   := $(SIM_OPT) +ahb_addr=$(AHB_ADDR)        # Passes AHB address parameter
SIM_OPT   := $(SIM_OPT) +ahb_len=$(AHB_LEN)          # Passes AHB length parameter
SIM_OPT   := $(SIM_OPT) +apb_tr=$(APB_TR)            # Passes APB transaction type parameter
SIM_OPT   := $(SIM_OPT) +apb_bp=$(APB_BP)            # Passes APB breakpoint parameter
SIM_OPT   := $(SIM_OPT) -cm line+cond+fsm+tgl+path+branch # Enables various coverage metrics
SIM_OPT   := $(SIM_OPT) -cm_dir $(COMP_DIR)/simv.vdb # Specifies directory for coverage database
SIM_OPT   := $(SIM_OPT) -cm_name $(UNIQUE_NAME)      # Sets a unique name for the coverage database
SIM_OPT   := $(SIM_OPT) -lca                         # Enables link-time code coverage analysis
ELAB_OPTS := $(ELAB_OPTS) -classdebug                # Enables class-level debugging in simulation

# GUI Options
GUI_OPT :=-gui +gui    # Enables GUI mode for simulation


#make run_sim OPT="$OPT" GUI=1

# Compile target to build design and testbench
compile:
	  $(BUILD_CMD) $(BUILD_OPT)    # Builds the design with specified build command and options

# Target to compile and optimize in sequence
build: compile run_all_tests 


# Run simulation with coverage collection and separate coverage database per test
run: 
	$(SIMV_CMD) $(SIM_OPT) $(USR_OPT) $(ELAB_OPTS)

#Run all tests
run_all_tests: test_01  

# Run simulation with GUI options enabled
gui:
	$(SIMV_CMD)  $(SIM_OPT) $(GUI_OPT) $(USR_OPT)




# Clean target to remove generated files and logs
clean:
	@rm -rf $(COMP_DIR)/compile.log          # Removes compile log
	@rm -rf $(COMP_DIR)/work                 # Removes work directory
	@rm -rf $(COMP_DIR)/design.bin           # Removes binary design files
	@rm -rf $(COMP_DIR)/coverage_dir         # Removes coverage directory
	@rm -rf $(COMP_DIR)/coverage.vdb         # Removes coverage database
	@rm -rf $(COMP_DIR)/coverage_report      # Removes coverage report
	@rm -rf $(COMP_DIR)/csrc                 # Removes csrc directory for compilation artifacts
	@rm -rf $(COMP_DIR)/DVEfiles             # Removes DVE files for interactive GUI
	@rm -rf $(COMP_DIR)/.fsm.sch.verilog.xml # Removes FSM schematic files
	@rm -rf $(COMP_DIR)/.inter.vpd.uvm       # Removes UVM interface files
	@rm -rf $(COMP_DIR)/d.vcd                # Removes VCD waveform dump
	@rm -rf $(COMP_DIR)/inter.vpd            # Removes intermediate VPD files
	@rm -rf $(COMP_DIR)/simv                 # Removes simulation executable
	@rm -rf $(COMP_DIR)/simv.cst             # Removes simulation constraint files
	@rm -rf $(COMP_DIR)/simv.daidir          # Removes simulation directory
	@rm -rf $(COMP_DIR)/simv.vdb             # Removes VCS database directory
	@rm -rf $(COMP_DIR)/vc_hdrs.h            # Removes header files generated by VCS
	@rm -rf $(COMP_DIR)/xcelium.d            # Removes xcelium-related directory
	@rm -rf $(COMP_DIR)/waves.shm            # Removes waveform storage directory
	@rm -rf $(COMP_DIR)/.simvision           # Removes SimVision files
	@rm -rf $(COMP_DIR)/*history             # Removes history files
	@rm -rf $(COMP_DIR)/*.d/                 # Removes directory for simulation artifacts
	@rm -rf $(COMP_DIR)/*.log                # Removes all log files
	@rm -rf $(COMP_DIR)/scrbrd_fd            # Removes scoreboard files
	@rm -rf $(COMP_DIR)/*.key                # Removes key files

