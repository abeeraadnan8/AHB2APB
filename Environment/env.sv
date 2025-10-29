class env extends uvm_env;
`uvm_component_utils(env)

//constructor method
function new(string name = "env", uvm_component parent = null);
super.new(name, parent);
endfunction


//declaration
ahb_agent ahb_agent1;
apb_agent apb_agent1;
scoreboard board;
uvm_event event_trig;
int WATCH_DOG; 

//build phase

virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);
//create instance

ahb_agent1 = ahb_agent :: type_id :: create ("ahb_agent1", this);
apb_agent1 = apb_agent :: type_id :: create ("apb_agent1", this);
board = scoreboard :: type_id :: create ("board", this);
event_trig = uvm_event_pool::get_global("in_scb_evnt");

endfunction

 // =============================
  // Connect Phase Method
  // =============================
  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    //connecting analysis port to scoreboard
    ahb_agent1.ahb_mon.ahb_port.connect(board.expt);
    apb_agent1.apb_mon.apb_port.connect(board.recv);
  endfunction  //connect_phase

  virtual task main_phase(uvm_phase phase);
    phase.raise_objection(this);
    `uvm_info("env", "Starting main_phase.. ", UVM_MEDIUM)
    super.main_phase(phase);

    // initialize watch dog timer value
    WATCH_DOG=1000ms;
     
    // fork join_any
    fork 
      begin
      `uvm_info("env", "Starting WATCH_DOG.. ", UVM_MEDIUM)
      
       #WATCH_DOG
      `uvm_info("env", "Starting WATCH_DOG Done .. ", UVM_MEDIUM)
       `uvm_fatal("env", "WATCH_DOG Timer Expired ")
      end 
      begin 
        `uvm_info("env", "wait for uvm_event .. ", UVM_MEDIUM)
         event_trig.wait_trigger();
        `uvm_info("env", "scoreboard event triggered.. ", UVM_MEDIUM)
      end 
    join_any
    
    phase.drop_objection(this);
    
  endtask // main_phase

endclass