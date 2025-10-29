class apb_driver extends uvm_driver #(apb_seq_item);
  `uvm_component_utils(apb_driver)

  // =============================
  // Constructor Method
  // =============================
  function new(string name = "apb_driver", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  apb_seq_item req, rsp;
  // virtual interface handle
  virtual apb_intf vif;

  // =============================
  // Build Phase Method
  // =============================  
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    req = apb_seq_item::type_id::create("req");
    rsp = apb_seq_item::type_id::create("rsp");
    // get interface
    if( ! uvm_config_db#(virtual apb_intf)::get(this , "" , "apb_vif", vif ))
        `uvm_fatal("inp_interface","No Interface Found for apb_driver")
   endfunction // build_phase

  // =============================
  // Main Phase Method
  // =============================
  virtual task main_phase(uvm_phase phase);
  super.main_phase(phase);
  `uvm_info(get_type_name(), "Main Phase Starting", UVM_NONE)

  // Wait for reset to go high before starting
  @(posedge vif.PCLK iff vif.PRESETn); //rese

  forever begin 
      
    // Get the next sequence item from the sequencer
    seq_item_port.get_next_item(req);

    // Drive item and get response
    drive_item(req);

    seq_item_port.item_done();
    rsp.set_id_info(req); 
    seq_item_port.put_response(rsp);

  end

  `uvm_info(get_type_name(), "Main Phase ended...", UVM_NONE)
endtask



// =============================
// Drive Item (APB Slave)
// =============================
virtual task drive_item(apb_seq_item req);


  vif.PRDATA  <= req.PRDATA;
  vif.PSLVERR <= req.PSLVERR;
  vif.PREADY  <= req.PREADY;

  // ---------------------------------------
  // Step 2: Wait for valid request from DUT
  // ---------------------------------------
  @(posedge vif.PCLK) begin  //PCLK
  // ----------------------------------------
  // Step 3: Capture DUT signals as response
  // ----------------------------------------
  rsp.PADDR   = vif.PADDR;
  rsp.PWRITE  = vif.PWRITE;
  rsp.PWDATA  = vif.PWDATA;
  rsp.PSEL    = vif.PSEL;
  rsp.PENABLE = vif.PENABLE;
  rsp.PSTRB   = vif.PSTRB;

end


endtask
endclass
