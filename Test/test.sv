class test extends uvm_test;
  `uvm_component_utils(test)

  // ahb_seq_wr handle
  //ahb_seq_wr ahb_wr;
  // apb_sequence handle
  apb_sequence apb_seq;
  // environment handle
  env ev;
  // Handle for the common configuration
  common_config cmn_cfg;     
  // ahb interface handle
  virtual ahb_intf ahb_vif;
  // ahb interface handle
  virtual apb_intf apb_vif;

  // =============================
  // Constructor Method
  // =============================
  function new(string name="test", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  // =============================
  // Build Phase Method
  // =============================
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    ev      = env::type_id::create("ev", this);
    // Create common configuration instance and randomize it
    cmn_cfg = common_config::type_id::create("cmn_cfg", this);
    cmn_cfg.randomize();
    // Set the common configuration in the UVM config DB
    uvm_config_db #(common_config)::set(null, "*", "cmn_cfg", cmn_cfg);
    // Set the virtual ahb interface in the uvm config DB 
    if(!uvm_config_db#(virtual ahb_intf)::get(this,"","ahb_vif",ahb_vif))
      `uvm_fatal("NVIF" , "No interface found") 
    // Set the virtual ahb interface in the uvm config DB 
    if(!uvm_config_db#(virtual apb_intf)::get(this,"","apb_vif",apb_vif))
      `uvm_fatal("NVIF" , "No interface found") 
  endfunction  //build_phase

  // =============================
  // Reset Phase Method
  // =============================
  virtual task reset_phase(uvm_phase phase);
    phase.raise_objection(this);
    super.reset_phase(phase);
    `uvm_info(get_type_name(), "Starting reset_phase.. ", UVM_NONE)
    reset(); 
    `uvm_info(get_type_name(), "ending reset_phase.. ", UVM_NONE)
    phase.drop_objection(this);
  endtask // reset_phase

  // ================================
  // End of Elaboration Phase Method
  // ================================
  virtual function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    uvm_top.print_topology();
  endfunction

  // Reset task 
  task reset();
  begin
    // AHB inputs
    ahb_vif.HRESET = 0;
    ahb_vif.HADDR  = 0;
    ahb_vif.HPROT  = 0;
    ahb_vif.HSIZE  = 0;
    ahb_vif.HBURST = 0;
    ahb_vif.HTRANS = 0;
    ahb_vif.HWRITE = 0;
    ahb_vif.HWDATA = 0;
    // APB inputs
    apb_vif.PCLKen  = 1;
    apb_vif.PRESETn = 0;
    apb_vif.PRDATA  = 0;
    apb_vif.PREADY  = 1; //0 should be set
    apb_vif.PSLVERR = 0;
    // Reset done
    repeat(2) @(posedge ahb_vif.HCLK);
    ahb_vif.HRESET = 1;
    apb_vif.PRESETn = 1;
  end
  endtask

endclass

