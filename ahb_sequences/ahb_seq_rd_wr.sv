class ahb_seq_rd_wr extends uvm_sequence#(ahb_seq_item);
  `uvm_object_utils(ahb_seq_rd_wr)

  // ahb_sequence_item handle
  ahb_seq_item ahb_item, rsp; //rsp
  // Handle for common configuration
  common_config cmn_cfg;
  //logic [63:0] addr[10];
  //int count;   //
  //ahb_seq_item req, rsp;

  // =============================
  // Constructor Method
  // =============================
  function new(string name="ahb_seq_rd_wr");
    super.new(name);
    //set_response_queue_depth(128);
  endfunction

  // =============================
  // Taskbody Method
  // =============================
  virtual task body();
    `uvm_info(get_type_name(),"Starting body Task",UVM_NONE)
    // AHB item instance
    //ahb_item = ahb_seq_item::type_id::create("ahb_item");
    // Retrieve the common configuration from the configuration database
    if (!uvm_config_db#(common_config)::get(get_sequencer(), "", "cmn_cfg", cmn_cfg))
      `uvm_fatal(get_type_name(), "Couldn't get common configurations")
    `uvm_info(get_type_name(),$sformatf("No of ahb transactions :%0d",cmn_cfg.ahb_cfg.ahb_tr),UVM_NONE)
    repeat (cmn_cfg.ahb_cfg.ahb_tr) begin
    //for(int i=0; i<cmn_cfg.ahb_cfg.ahb_tr; i++) begin
      ahb_item = ahb_seq_item::type_id::create("ahb_item");
      rsp = ahb_seq_item::type_id::create("rsp");

      start_item(ahb_item);

      // Apply constraints inside randomize using 'with'
      assert (ahb_item.randomize() with {
        HSIZE  == cmn_cfg.ahb_cfg.ahb_sz;
        HBURST == 3'd0;                // single burst
        HPROT  == 4'b0011;             // privileged data access
        HTRANS == 2'b10;               // non-sequential
      }) else //begin
        `uvm_error(get_type_name(), "Randomization failed for ahb_item")
      //end

      // Address and write logic
      if (cmn_cfg.ahb_cfg.ahb_var1) begin
        ahb_item.HADDR = $urandom_range(4095,8193) & ~((1 << cmn_cfg.ahb_cfg.ahb_sz) - 1);
        ahb_item.HWRITE =$urandom_range(0, 1);  // randomly choose read/write
      end
      else begin
        ahb_item.HADDR  = cmn_cfg.ahb_cfg.ahb_addr;
        ahb_item.HWRITE = $urandom_range(0, 1);//~ahb_item.HWRITE;//cmn_cfg.ahb_cfg.ahb_wr_en;
      end

      finish_item(ahb_item);
      //get_response(rsp); 

      `uvm_info(get_type_name(), $sformatf(
        "Transaction sent => ADDR: 0x%0h, WRITE: %0b, SIZE: %0d, BURST: %0d, TRANS: %0b",
        ahb_item.HADDR, ahb_item.HWRITE, ahb_item.HSIZE, ahb_item.HBURST, ahb_item.HTRANS
      ), UVM_LOW)
    end

    `uvm_info(get_type_name(), "Ending body Task", UVM_MEDIUM)
  endtask
endclass
   
