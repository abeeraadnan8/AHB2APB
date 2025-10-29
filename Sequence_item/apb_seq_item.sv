class apb_seq_item extends uvm_sequence_item;

  // constructor
  function new(string name = "apb_seq_item");
    super.new(name);
  endfunction 
  // transaction fields
  bit [31:0] PADDR;      
  bit        PSEL;       
  bit        PENABLE;
  bit [2:0]  PPROT;
  bit [3:0]  PSTRB;    
  bit        PWRITE;     
  bit [31:0] PWDATA;     
  rand bit [31:0] PRDATA;     
  bit        PREADY;     
  bit        PSLVERR;  

  // ============================
  // Automation Macros
  // ============================
  `uvm_object_utils_begin(apb_seq_item)

  `uvm_field_int(PADDR,UVM_ALL_ON + UVM_DEC)
  `uvm_field_int(PWRITE,UVM_ALL_ON+ UVM_DEC)
  `uvm_field_int(PENABLE,UVM_ALL_ON + UVM_DEC + UVM_NOCOMPARE)
  `uvm_field_int(PPROT,UVM_ALL_ON + UVM_DEC + UVM_NOCOMPARE)
  `uvm_field_int(PSTRB,UVM_ALL_ON + UVM_DEC + UVM_NOCOMPARE)
  `uvm_field_int(PWDATA,UVM_ALL_ON + UVM_DEC)
  `uvm_field_int(PRDATA,UVM_ALL_ON + UVM_HEX) //+ UVM_NOCOMPARE
  `uvm_field_int(PREADY,UVM_ALL_ON + UVM_DEC + UVM_NOCOMPARE) //
  `uvm_field_int(PSLVERR,UVM_ALL_ON + UVM_DEC) //

  `uvm_object_utils_end

  // ==============================================================================================
  // Custom display function
  // ==============================================================================================
  virtual function void display_apb(string name);
    string msg; 
    msg = $sformatf("\n This is being displayed  from %s \n", name);
    msg = {msg, $sformatf("PWRITE = %0d PADDR= %0d PWDATA= %0h PSEL= %0d PRDATA = %0h PREADY = %0d PSLVERR = %d",PWRITE,PADDR,PWDATA,PSEL,PRDATA,PREADY,PSLVERR)};
    `uvm_info(name, msg, UVM_MEDIUM)
  endfunction 

endclass 




