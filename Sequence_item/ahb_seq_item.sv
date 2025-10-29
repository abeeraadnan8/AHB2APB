class ahb_seq_item extends uvm_sequence_item;

  //bridge_config brdg_cfg;
  ahb_config brdg_cfg;
  bit Address_A8_mode, Address_A4_mode, Address_A2_mode, Address_A1_mode;

  // constructor
  function new(string name = "ahb_seq_item");
    super.new(name);
  endfunction
   
  // transaction fields
  rand bit [31:0] HADDR;
  rand bit        HWRITE;
  rand bit [1:0]  HTRANS; 
  rand bit [2:0]  HSIZE;
  rand bit [2:0]  HBURST;
  rand bit [3:0]  HPROT;
  rand bit [63:0] HWDATA;
  bit      [63:0] HRDATA;
  bit             HREADY;
  bit             HRESP;
 
  // ============================
  // Automation Macros
  // ============================
  `uvm_object_utils_begin(ahb_seq_item)

  `uvm_field_int(HADDR, UVM_ALL_ON + UVM_DEC)
  `uvm_field_int(HWRITE,UVM_ALL_ON + UVM_DEC)
  `uvm_field_int(HTRANS,UVM_ALL_ON + UVM_DEC + UVM_NOCOMPARE)
  `uvm_field_int(HBURST,UVM_ALL_ON + UVM_DEC + UVM_NOCOMPARE)
  `uvm_field_int(HPROT, UVM_ALL_ON + UVM_DEC + UVM_NOCOMPARE)
  `uvm_field_int(HSIZE, UVM_ALL_ON + UVM_DEC + UVM_NOCOMPARE)
  `uvm_field_int(HWDATA,UVM_ALL_ON + UVM_DEC)
  `uvm_field_int(HRDATA,UVM_ALL_ON + UVM_HEX)
  `uvm_field_int(HREADY,UVM_ALL_ON + UVM_DEC)
  `uvm_field_int(HRESP, UVM_ALL_ON + UVM_DEC)

  `uvm_object_utils_end


  // ==============================================================================================
  // Custom display function
  // ==============================================================================================
  virtual function void display_ahb(string name);
    string msg; 
    msg = $sformatf("\n This is being displayed  from %s \n", name);
    msg = {msg, $sformatf("HWRITE = %0d HADDR= %0d HWDATA= %0h HTRANS= %0d HRDATA = %0h HREADY = %0d HRESP = %0d",HWRITE,HADDR,HWDATA,HTRANS,HRDATA,HREADY,HRESP)};
    `uvm_info(name, msg, UVM_MEDIUM)
  endfunction // display_pkt

endclass // ahb_seq_item

