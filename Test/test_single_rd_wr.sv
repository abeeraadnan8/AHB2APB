class test_single_rd_wr extends test;
  `uvm_component_utils(test_single_rd_wr)

  //Randomize sequence of ahb single rd/wr burst
  ahb_seq_rd_wr ahb_rd_wr;
   apb_sequence apb_seq;

  // =============================
  // Constructor Method
  // =============================
  function new(string name="test_single_rd_wr", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  // =============================
  // Build Phase Method
  // =============================
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // ahb sequence class instance
    ahb_rd_wr = ahb_seq_rd_wr::type_id::create("ahb_rd_wr");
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
        ahb_rd_wr.start(ev.ahb_agent1.ahb_sequencer);
        apb_seq.start(ev.apb_agent1.apb_sequencer);
      join
    `uvm_info(get_type_name(), "ending main_phase.. ", UVM_NONE)
    phase.drop_objection(this);
  endtask // main_phase
endclass

