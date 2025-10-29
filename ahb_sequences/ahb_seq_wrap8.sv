class ahb_seq_wrap8 extends uvm_sequence#(ahb_seq_item);
  `uvm_object_utils(ahb_seq_wrap8)

  // ahb_sequence_item handle
  ahb_seq_item ahb_item;
  // Handle for common configuration
  common_config cmn_cfg;
  // Burst Length and flags
  int burst_length;
  int en_sig, wrap_boundary, wrap_base;
  int start_address;
  logic [31:0] wrap_address;
  // =============================
  // Constructor
  // =============================
  function new(string name = "ahb_seq_wrap8");
    super.new(name);
  endfunction

  // =============================
  // Task Body
  // =============================
  virtual task body();
    `uvm_info(get_type_name(), "Starting body Task", UVM_NONE)

    // Create AHB item
    ahb_item = ahb_seq_item::type_id::create("ahb_item");

    // Get config
    if (!uvm_config_db#(common_config)::get(get_sequencer(), "", "cmn_cfg", cmn_cfg))
      `uvm_fatal(get_type_name(), "Couldn't get common configurations")

    `uvm_info(get_type_name(), $sformatf("No of AHB transactions: %0d", cmn_cfg.ahb_cfg.ahb_len), UVM_NONE)

    // Initialize burst parameters
    if (cmn_cfg.ahb_cfg.ahb_var1) begin
      start_address = $urandom_range(4095, 8193) & ~((1 << cmn_cfg.ahb_cfg.ahb_sz) - 1);
    end else begin
      start_address = cmn_cfg.ahb_cfg.ahb_addr;
    end

    burst_length   = 8;  // WRAP8
    en_sig         = 1;  // enable write
    wrap_boundary  = burst_length * (1 << cmn_cfg.ahb_cfg.ahb_sz);
    wrap_base      = (start_address / wrap_boundary) * wrap_boundary;
    wrap_address   = start_address;

    // Generate burst transactions
    repeat(cmn_cfg.ahb_cfg.ahb_tr) begin
      for (int i = 0; i < burst_length; i++) begin
        start_item(ahb_item);

        //if (i < burst_length) begin
          ahb_item.randomize();
          ahb_item.HWRITE = en_sig;
          ahb_item.HADDR  = wrap_address;
          ahb_item.HSIZE  = cmn_cfg.ahb_cfg.ahb_sz;
          ahb_item.HBURST = 3'b100;     // WRAP8
          ahb_item.HPROT  = 4'b0011;

          ahb_item.HTRANS = (i == 0) ? 2'b10 : 2'b11;

          `uvm_info(get_type_name(),
            $sformatf("AHB Burst Transaction %0d: Addr=0x%0h, HTRANS=%0b",
                      i, ahb_item.HADDR, ahb_item.HTRANS), UVM_NONE)
          
        finish_item(ahb_item);
        wrap_address = wrap_base + (((wrap_address - wrap_base) + (1 << cmn_cfg.ahb_cfg.ahb_sz)) % wrap_boundary);
      end
      
    end

    `uvm_info(get_type_name(), "Ending body Task", UVM_NONE)
  endtask
endclass