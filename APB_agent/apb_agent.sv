class apb_agent extends uvm_agent;

  `uvm_component_utils(apb_agent)

  function new(string name="apb_agent", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  // Monitor handle
  apb_monitor apb_mon;
  // Driver  handle
  apb_driver apb_driv;
  // Sequencer Handle
  uvm_sequencer#(apb_seq_item) apb_sequencer;

  // =============================
  // Build Phase Method
  // =============================
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
  // Monitor handle instance
  apb_mon = apb_monitor::type_id::create("apb_mon",this);

  apb_driv =apb_driver::type_id::create("apb_driv",this);
  // Sequencer Handle instance
  apb_sequencer =uvm_sequencer#(apb_seq_item)::type_id::create("apb_sequencer",this);

  endfunction

  // =============================
  // Connect Phase Method
  // =============================
  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    apb_driv.seq_item_port.connect(apb_sequencer.seq_item_export);
    
  endfunction

endclass