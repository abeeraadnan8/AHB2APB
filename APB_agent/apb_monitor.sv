class apb_monitor extends uvm_monitor;
  `uvm_component_utils(apb_monitor)

  // =============================
  // Constructor Method
  // =============================
  function new(string name="apb_monitor", uvm_component parent=null);
    super.new(name, parent);
  endfunction // new

  // uvm_analysis_port handle
  uvm_analysis_port #(apb_seq_item) apb_port;
  // virtual interface handle
  virtual apb_intf vif;
  // seq item handle
  apb_seq_item pkt;
  
  // =============================
  // Build Phase Method
  // =============================
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
      // get interface
      if( !uvm_config_db#(virtual apb_intf)::get(this,"","apb_vif",vif))
          `uvm_fatal("apb_interface", " APB Monitor Can't access Interface")
      else 
         `uvm_info("apb_interface", "APB Monitor got access of apb_interface",UVM_MEDIUM)
      pkt = apb_seq_item::type_id::create("pkt");
      // analysis port instance
      apb_port = new("apb_port",this);

  endfunction // build_phase

  // =============================
  // Main Phase Method
  // =============================
  virtual task main_phase(uvm_phase phase);
    super.main_phase(phase);
    `uvm_info(get_type_name(),"Main Phase Starting",UVM_NONE)
    data_apb();
    `uvm_info(get_type_name(),"Main Phase ended ....",UVM_NONE)
  endtask // main_phase

  // =============================
  // Collecting data
  // =============================
  task data_apb ;
    forever begin 
      // collect apbput data from interface 
      @(posedge vif.PCLK iff (vif.PREADY && vif.PENABLE)) 
      begin 
        pkt.PADDR   = vif.PADDR;            
        pkt.PSEL    = vif.PSEL;           
        pkt.PENABLE = vif.PENABLE;
        pkt.PPROT   = vif.PPROT;
        pkt.PSTRB   = vif.PSTRB;        
        pkt.PWRITE  = vif.PWRITE;         
        pkt.PWDATA  = vif.PWDATA;          
        pkt.PRDATA  = vif.PRDATA;          
        pkt.PREADY  = vif.PREADY;         
        pkt.PSLVERR = vif.PSLVERR; 
      end 
      pkt.display_apb("apb_monitor");
      // write to scoreboard
      apb_port.write(pkt);
    end
  endtask

endclass
