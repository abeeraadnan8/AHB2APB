class ahb_monitor extends uvm_monitor;
  `uvm_component_utils(ahb_monitor)

  // =============================
  // Constructor Method
  // =============================
  function new(string name="ahb_monitor", uvm_component parent=null);
    super.new(name, parent);
  endfunction // new

  // uvm_analysis_port handle
  uvm_analysis_port #(ahb_seq_item) ahb_port;


  // virtual interface handle
  virtual ahb_intf vif; 

  // semaphore for locking the phases to monitor
  semaphore lock = new(1);
  ahb_seq_item pkt;

  // registers to hold the address phase for corresponding data phase
  bit [31:0] haddr;
  bit        hwrite;
  bit [1:0]  htrans;
  bit [2:0]  hsize;
  bit [2:0]  hburst;
  bit [3:0]  hprot;
  
  // =============================
  // Build Phase Method
  // =============================
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
      // get interface
      if( !uvm_config_db#(virtual ahb_intf)::get(this,"","ahb_vif",vif))
          `uvm_fatal("ahb_interface", " ahb Monitor Can't access Interface")
      else 
         `uvm_info("ahb_interface", "ahb Monitor got access of ahb_interface",UVM_MEDIUM)
      // analysis port instance
      pkt = ahb_seq_item::type_id::create("pkt");
      ahb_port = new("ahb_port",this);

  endfunction // build_phase

  // =============================
  // Main Phase Method
  // =============================
  virtual task main_phase(uvm_phase phase);
    super.main_phase(phase);
    `uvm_info(get_type_name(),"Main Phase Starting",UVM_NONE)
    //parallel tasks to monitor address phase signals with its data phase
    fork
      data_collect();
      data_collect();
    join
 
    `uvm_info(get_type_name(),"Main Phase ended ....",UVM_NONE)
  endtask // main_phase

  // =============================
  // Collecting data
  // =============================
  task data_collect;
    
    // initializing registers to zero
    haddr  = 0;
    hwrite = 0;
    htrans = 0;
    hsize  = 0;
    hburst = 0;
    hprot  = 0;

    forever begin
      //ahb_seq_item pkt = ahb_seq_item::type_id::create("pkt");
      // semaphore lock
      lock.get();
      // Collect address phase
      @(posedge vif.HCLK iff (vif.HREADY && vif.HRESET));     
      haddr  = vif.HADDR;
      hwrite = vif.HWRITE;
      htrans = vif.HTRANS;
      hsize  = vif.HSIZE;
      hburst = vif.HBURST;
      hprot  = vif.HPROT;
      // semaphore release
      lock.put();
      // Collect data phase (which belongs to the previous address phase)
      @(posedge vif.HCLK iff vif.HREADY);
      pkt.HWDATA = vif.HWDATA;
      pkt.HRDATA = vif.HRDATA;
      pkt.HREADY = vif.HREADY;
      pkt.HRESP  = vif.HRESP;
      pkt.HADDR  = haddr; 
      pkt.HWRITE = hwrite;
      pkt.HTRANS = htrans;
      pkt.HSIZE  = hsize;
      pkt.HBURST = hburst;
      pkt.HPROT  = hprot;

      pkt.display_ahb("ahb_monitor");
      // write to scoreboard port
      ahb_port.write(pkt);
    end
  endtask

endclass

