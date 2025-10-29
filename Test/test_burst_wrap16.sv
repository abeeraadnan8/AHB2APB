class test_burst_wrap16 extends test;
  `uvm_component_utils(test_burst_wrap16)

  //Randomize sequence of ahb single rd/wr burst
   ahb_seq_wrap16 ahb_wrap16;
   apb_sequence apb_seq;

  // =============================
  // Constructor Method
  // =============================
  function new(string name="test_burst_wrap16", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  // =============================
  // Build Phase Method
  // =============================
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // ahb sequence class instance
    ahb_wrap16 = ahb_seq_wrap16::type_id::create("ahb_wrap16");
    apb_seq = apb_sequence::type_id::create("apb_seq");
  endfunction

  // =============================
  // Main Phase Method
  // =============================
  virtual task main_phase(uvm_phase phase);
    super.main_phase(phase);
    phase.raise_objection(this);
    `uvm_info(get_type_name(), "Starting main_phase.. ", UVM_NONE)
      fork
        ahb_wrap16.start(ev.ahb_agent1.ahb_sequencer);
        apb_seq.start(ev.apb_agent1.apb_sequencer);
      join
    `uvm_info(get_type_name(), "ending main_phase.. ", UVM_NONE)
    phase.drop_objection(this);
  endtask // main_phase
endclass

