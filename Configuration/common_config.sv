class common_config extends uvm_component;
  `uvm_component_utils(common_config)

  // ahb_config handle
  ahb_config ahb_cfg;
  // apb_config handle
  apb_config apb_cfg;
  

  // =============================
  // Constructor Method
  // =============================
  function new(string name="common_config", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  // =============================
  // Post Randomization Method
  // =============================
  function void post_randomize();
    // Create AHB configuration object using factory
    ahb_cfg = ahb_config::type_id::create("ahb_cfg", this);
    // Create APB configuration object using factory
    apb_cfg = apb_config::type_id::create("apb_cfg", this);
    // Randomize AHB configuration object
    ahb_cfg.randomize();
    // Randomize APB configuration object
    apb_cfg.randomize();
  endfunction : post_randomize

endclass
