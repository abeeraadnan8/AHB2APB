class ahb_agent extends uvm_agent;
  `uvm_component_utils(ahb_agent)

  function new(string name="ahb_agent", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  // Monitor handle
  ahb_monitor ahb_mon;
  // Driver  handle
  ahb_driver ahb_driv;
  // Sequencer Handle
  uvm_sequencer#(ahb_seq_item) ahb_sequencer;

  // =============================
  // Build Phase Method
  // =============================
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
  // Monitor handle instance
  ahb_mon = ahb_monitor::type_id::create("ahb_mon",this);

  ahb_driv =ahb_driver::type_id::create("ahb_driv",this);
  // Sequencer Handle instance
  ahb_sequencer =uvm_sequencer#(ahb_seq_item)::type_id::create("ahb_sequencer",this);

  endfunction

  // =============================
  // Connect Phase Method
  // =============================
  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    ahb_driv.seq_item_port.connect(ahb_sequencer.seq_item_export);
    
  endfunction

endclass