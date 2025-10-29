class apb_config extends uvm_component;
  `uvm_component_utils(apb_config)

  // APB no of transactions
  int apb_tr;
  int apb_ws;
  int apb_cys;
  // String for transactions
  string apb_tr_arg;
  string apb_ws_arg;
  string apb_cys_arg;

  // =============================
  // Constructor Method
  // =============================
  function new(string name="apb_config", uvm_component parent=null);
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
    //transaction here menas number of transactions apb will carry
    //bp means if wawsed cycles needed or not
    apb_tr = clp.get_arg_value("+apb_tr=", apb_tr_arg) ? apb_tr_arg.atoi() : 0;
    apb_ws = clp.get_arg_value("+apb_ws=", apb_ws_arg) ? apb_ws_arg.atoi() : 0;
    apb_cys = clp.get_arg_value("+apb_cys=", apb_cys_arg) ? apb_cys_arg.atoi() : 0;

  endfunction : post_randomize
endclass

