class ahb_config extends uvm_component;
  `uvm_component_utils(ahb_config)

  // AHB no of transactions
  int ahb_tr;
  int ahb_sz;
  int ahb_wr_en;
  int ahb_addr;
  int ahb_var1;
  int ahb_len;
  // Plus Args for transactions
  string ahb_tr_arg;
  string ahb_sz_arg;
  string ahb_wr_en_arg;
  string ahb_addr_arg;
  string ahb_var1_arg;
  string ahb_len_arg;
  // =============================
  // Constructor Method
  // =============================
  function new(string name="ahb_config", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  // =============================
  // Post Randomization Method
  // =============================
  function void post_randomize();
    // Get the instance of the command-line processor
    uvm_cmdline_processor clp;
    clp = uvm_cmdline_processor::get_inst();
    // Get command-line argument values and convert them to integers
    ahb_tr = clp.get_arg_value("+ahb_tr=", ahb_tr_arg) ? ahb_tr_arg.atoi() : 0;
    ahb_sz = clp.get_arg_value("+ahb_sz=", ahb_sz_arg) ? ahb_sz_arg.atoi() : 0;
    ahb_wr_en = clp.get_arg_value("+ahb_wr_en=", ahb_wr_en_arg) ? ahb_wr_en_arg.atoi() : 0;
    ahb_addr = clp.get_arg_value("+ahb_addr=", ahb_addr_arg) ? ahb_addr_arg.atoi() : 0;
    ahb_var1 = clp.get_arg_value("+ahb_var1=", ahb_var1_arg) ? ahb_var1_arg.atoi() : 0;
    ahb_len = clp.get_arg_value("+ahb_len=", ahb_len_arg) ? ahb_len_arg.atoi() : 0;
  endfunction : post_randomize
endclass

