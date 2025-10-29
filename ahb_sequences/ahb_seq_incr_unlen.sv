class ahb_seq_incr_unlen extends uvm_sequence#(ahb_seq_item);
  `uvm_object_utils(ahb_seq_incr_unlen)

  // ahb_sequence_item handle
  ahb_seq_item ahb_item, ahb_req;
  // Handle for common configuration
  common_config cmn_cfg;
  // Burst Length
  int burst_length;
  // read/write flag
  bit en_sig, permit;
  // Starting address
  bit [31:0] start_address;
  
  // =============================
  // Constructor Method
  // =============================
  function new(string name="ahb_seq_incr_unlen");
    super.new(name);
  endfunction

  // =============================
  // Taskbody Method
  // =============================
  virtual task body();
  `uvm_info(get_type_name(), "Starting body Task", UVM_NONE)
  // Instantiating a single AHB item
  ahb_item = ahb_seq_item::type_id::create("ahb_item");
  // Retrieve the common configuration from the config database
  if (!uvm_config_db#(common_config)::get(get_sequencer(), "", "cmn_cfg", cmn_cfg))
    `uvm_fatal(get_type_name(), "Couldn't get common configurations")
  `uvm_info(get_type_name(), $sformatf("No of AHB transactions: %0d", cmn_cfg.ahb_cfg.ahb_tr), UVM_NONE)
  // Initializing starting address and count for an incr4 burst
  if (cmn_cfg.ahb_cfg.ahb_var1) begin
       start_address = $urandom_range(4095,8193) & ~((1 << cmn_cfg.ahb_cfg.ahb_sz) - 1);
      end
      else begin
            start_address   = cmn_cfg.ahb_cfg.ahb_addr;  // Starting address
          end 
  burst_length    = cmn_cfg.ahb_cfg.ahb_len;                         // INCR4 burst (4 transfers)
  en_sig          = 1;                        // enable read/write ops
  // Generate AHB incr4 burst transactions
  repeat(cmn_cfg.ahb_cfg.ahb_tr) begin  //28 trans sent (5 x 5 = 25 + 3)
    for (int i = 0; i <= burst_length; i++) begin
      // Start and finish each item
      start_item(ahb_item);
      if (i < burst_length) begin
        // Control the HTRANS signal: first transfer is NONSEQ, subsequent transfers are SEQ
        if (i == 0) 
          ahb_item.HTRANS = 2'b10;  // NONSEQ (first transfer)
        else 
          ahb_item.HTRANS = 2'b11;  // SEQ (subsequent transfers)
        // Randomize and set required signals
        //ahb_item.randomize();
        ahb_item.HWDATA = 64'h1000 + i;
        ahb_item.HWRITE = en_sig;                                          // enable read/write opration 
        ahb_item.HADDR  = start_address + (i << cmn_cfg.ahb_cfg.ahb_sz); // Increment by 4 or 8 bytes for each transfer
        ahb_item.HSIZE  = cmn_cfg.ahb_cfg.ahb_sz;                        // HSIZE = word (32 bits)
        ahb_item.HBURST = 3'b001;                                          // HBURST = INCR (incrementing burst)
        ahb_item.HPROT = 4'b0011;                                       // HPROT =  privileged data access
        `uvm_info(get_type_name(), $sformatf("AHB Burst Transaction %0d: Addr=0x%0h, HTRANS=%0b", i, ahb_item.HADDR, ahb_item.HTRANS), UVM_NONE)     
      end
      else begin
        ahb_item.HWDATA= 64'd0;
        ahb_item.HWRITE = en_sig;//1'b0;  
        ahb_item.HADDR  = 32'd0; 
        ahb_item.HSIZE = 3'd0;        
        ahb_item.HBURST= 3'd0;          
        ahb_item.HPROT = 4'd0;       
        ahb_item.HTRANS = 2'b00;
        `uvm_info(get_type_name(), $sformatf("AHB Burst Transaction %0d: Addr=0x%0h, HTRANS=%0b", i, ahb_item.HADDR, ahb_item.HTRANS), UVM_NONE)
      end
      finish_item(ahb_item);
    end
     //en_sig = ~en_sig; //~
  end
  `uvm_info(get_type_name(), "Ending body Task", UVM_NONE)
  endtask
endclass

