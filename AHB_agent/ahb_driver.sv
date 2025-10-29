class ahb_driver extends uvm_driver #(ahb_seq_item);
  `uvm_component_utils(ahb_driver)

    // virtual interface handle
  virtual ahb_intf vif;
  ahb_seq_item req, rsp; //rsp
  semaphore phase_lock = new(1); // semaphore to lock phases with key 1
  //ahb_seq_item ahb_item;

  // =============================
  // Constructor Method
  // =============================
  function new(string name = "ahb_driver", uvm_component parent=null);
    super.new(name, parent);
  endfunction


  // =============================
  // Build Phase Method
  // =============================  
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    req = ahb_seq_item::type_id::create("req");
    rsp = ahb_seq_item::type_id::create("rsp"); //
    // get interface
    if( ! uvm_config_db#(virtual ahb_intf)::get(this , "" , "ahb_vif", vif ))
        `uvm_fatal("inp_interface","No Interface Found for inp_driver")
   endfunction // build_phase

  // =============================
  // Main Phase Method
  // =============================
  virtual task main_phase(uvm_phase phase);
    super.main_phase(phase);
     `uvm_info(get_type_name(),"Main Phase Starting",UVM_NONE)

      @(posedge vif.HCLK iff vif.HRESET)
      //call drive item twice to drive addr and data phase in parallel
      fork 
        drive_item();
        drive_item();
      join 

    `uvm_info(get_type_name(),"Main Phase ended...",UVM_NONE)
  endtask // main_phase

  // =============================
  // Drive Item Method
  // =============================
  task automatic drive_item();

    forever begin           
      // phase locked
      phase_lock.get();
      seq_item_port.get(req); //get_next_item
      //seq_item_port.get(req); 
      //-------ADDRESS PHASE starts here------     
      vif.HADDR  <= req.HADDR;  
      vif.HWRITE <= req.HWRITE;
      vif.HSIZE  <= req.HSIZE;
      vif.HBURST <= req.HBURST;
      vif.HTRANS <= req.HTRANS;
      vif.HPROT  <= req.HPROT;
      @(posedge vif.HCLK); //prev was there
      while(vif.HREADY != 1) begin 
        @(posedge vif.HCLK);
      end 
      //seq_item_port.item_done(); 
      phase_lock.put(); 
      //seq_item_port.item_done(); 

      //--------ADDRESS PHASE ends here-------
        
      //--------DATA PHASE starts here-------- 
      // check if write transaction
      if (req.HWRITE) begin
        vif.HWDATA <= req.HWDATA;           // write data
        //@(posedge vif.HCLK); //prev was there
        while(vif.HREADY!=1)begin            // wait for HREADY
          @(posedge vif.HCLK);
        end
      end else begin
        //@(posedge vif.HCLK);
        vif.HWDATA <= 0; //additional placed rn
        while(vif.HREADY!=1)begin            // wait for HREADY
          @(posedge vif.HCLK);
        end
        rsp.HRDATA <= vif.HRDATA;           // read data //rsp
      end    
        rsp.HRESP  <= vif.HRESP;            //rsp


      end    
     `uvm_info(get_type_name(),"Driving Signals to DUT",UVM_MEDIUM)
  endtask // drive_item 
   
endclass// ahb_driver