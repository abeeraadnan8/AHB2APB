// Implementation ports macros
`uvm_analysis_imp_decl(_spkt)
`uvm_analysis_imp_decl(_rpkt)

class scoreboard extends uvm_scoreboard;
  `uvm_component_utils(scoreboard)

  // Implementation ports hanld
  uvm_analysis_imp_rpkt#(apb_seq_item,scoreboard) recv;
  uvm_analysis_imp_spkt#(ahb_seq_item,scoreboard) expt;
  // handle for common config
  common_config cmn_cfg;
  // Queue of seq item
  ahb_seq_item ahb_que[$], ahb_que_act[$];
  // Queue of seq item
  apb_seq_item apb_que[$], apb_que_act[$];
  // AHB seq item handles for epected and actual item
  ahb_seq_item ahb_pkt, ahb_pkt1, exp_ahb, exp_ahb1;
  // APB seq item handles for epected and actual item
  apb_seq_item apb_pkt, apb_pkt1, exp_apb, exp_apb1;
  // Compare flags
  int match, mismatch, mod;
  int size, cal, cnt;
  // Previous data
  bit [31:0] prev;
  // set flag
  bit set, prob;
  // uvm event
  uvm_event in_scb_evnt, done;


  // =============================
  // Constructor Method
  // =============================
  function new(string name="scoreboard", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  // =============================
  // Build Phase Method
  // =============================
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // instance monitor ports
    recv = new("recv",this);
    expt = new("expt",this);
    // Create instance for AHB seq_item
    ahb_pkt = ahb_seq_item::type_id::create("ahb_pkt",this);
    ahb_pkt1 = ahb_seq_item::type_id::create("ahb_pkt1",this); 
    exp_ahb = ahb_seq_item::type_id::create("exp_ahb",this);
    exp_ahb1 = ahb_seq_item::type_id::create("exp_ahb1",this); 
    // Create instance for APB seq_item
    apb_pkt  = apb_seq_item::type_id::create("apb_pkt",this);
    apb_pkt1 = apb_seq_item::type_id::create("apb_pkt1",this);
    exp_apb  = apb_seq_item::type_id::create("exp_apb",this);
    exp_apb1 = apb_seq_item::type_id::create("exp_apb1",this);
    // Instance for common config
    cmn_cfg = common_config::type_id::create("cmn_cfg",this);
    //setting the common config in config_db
    uvm_config_db #(common_config) ::get(this,"","cmn_cfg",cmn_cfg);
    // uvm event instance
    in_scb_evnt = uvm_event_pool::get_global("in_scb_evnt");
    // uvm event instance
    done = uvm_event_pool::get_global("done");
  endfunction  //build_phase

  // ===========================================
  // write function to push expecter data in que
  // ===========================================
  virtual function void write_spkt(ahb_seq_item sent); //ahb side
    //###########################
    // Golden data for bridge rsp
    //###########################
    `uvm_info(get_type_name(), $sformatf("HTRANS = %0d, HSIZE = %0d, HWRITE = %0b", sent.HTRANS, sent.HSIZE, sent.HWRITE), UVM_LOW) //
    if (sent.HTRANS > 1) begin
      exp_apb.PADDR    = sent.HADDR ; 
      exp_apb.PWRITE   = sent.HWRITE;
      exp_apb.PREADY   = sent.HREADY;
      exp_apb1.PADDR   = sent.HADDR+ 4; 
      exp_apb1.PWRITE  = sent.HWRITE;
      exp_apb1.PREADY  = sent.HREADY;
      if (sent.HWRITE) begin
        set = 1;
        cal = sent.HADDR / 4;
        mod = cal%2;
      end
      else begin
        set = 0;
      end

      if (set) begin
        if (sent.HSIZE == 0) begin
          if (exp_apb.PADDR%8 == 0) begin
            exp_apb.PWDATA  = {24'd0,sent.HWDATA[7:0]};
          end
          else if (exp_apb.PADDR %8 == 1) begin
            exp_apb.PWDATA  = {16'd0,sent.HWDATA[15:8],8'd0};
          end
          else if (exp_apb.PADDR %8 == 2) begin
            exp_apb.PWDATA = {8'd0,sent.HWDATA[23:16],16'd0};
          end
          else if (exp_apb.PADDR %8 == 3) begin
            exp_apb.PWDATA  = {sent.HWDATA[31:24],24'd0};
          end
          else if (exp_apb.PADDR %8 == 4) begin
            exp_apb.PWDATA  = {24'd0,sent.HWDATA[39:32]};
          end
          else if (exp_apb.PADDR %8 == 5) begin
            exp_apb.PWDATA  = {16'd0,sent.HWDATA[47:40],8'd0};
          end
          else if (exp_apb.PADDR %8 == 6) begin
            exp_apb.PWDATA  = {8'd0,sent.HWDATA[55:48],16'd0};
          end
          else if (exp_apb.PADDR %8 == 7) begin
            exp_apb.PWDATA  = {sent.HWDATA[63:56],24'd0};
          end
        end
        else if (sent.HSIZE == 1) begin
          if (exp_apb.PADDR %8 == 0) begin
            exp_apb.PWDATA  = {16'd0,sent.HWDATA[15:0]};
          end
          else if (exp_apb.PADDR %8 == 1) begin
            exp_apb.PWDATA  = {16'd0,sent.HWDATA[15:0]};
          end
          else if (exp_apb.PADDR %8 == 2) begin
            exp_apb.PWDATA  = {sent.HWDATA[31:16],16'd0};
          end
          else if (exp_apb.PADDR %8 == 3) begin
            exp_apb.PWDATA  = {sent.HWDATA[31:16],16'd0};
          end
          else if (exp_apb.PADDR %8 == 4) begin
            exp_apb.PWDATA  = {16'd0,sent.HWDATA[47:32]};
          end
          else if (exp_apb.PADDR %8 == 5) begin
            exp_apb.PWDATA  = {16'd0,sent.HWDATA[47:32]};
          end
          else if (exp_apb.PADDR %8 == 6) begin
            exp_apb.PWDATA  = {sent.HWDATA[63:48],16'd0};
          end
          else if (exp_apb.PADDR %8 == 7) begin
            exp_apb.PWDATA  = {sent.HWDATA[63:48],16'd0};
          end
        end
        else if (sent.HSIZE == 2) begin
          if (mod) begin
            exp_apb.PWDATA  = sent.HWDATA[63:32];
          end
          else begin
            exp_apb.PWDATA  = sent.HWDATA[31:0];
          end
        end
        else if (sent.HSIZE == 3) begin
          if (mod) begin
            exp_apb.PWDATA  = sent.HWDATA[63:32];
            exp_apb1.PWDATA  = sent.HWDATA[31:0];
          end
          else begin
            exp_apb.PWDATA  = sent.HWDATA[31:0];
            exp_apb1.PWDATA  = sent.HWDATA[63:32];
          end
        end
      end 

      // Stored expected Output that should be compared
      $cast(apb_pkt,exp_apb.clone());
      // Stored expected Output that should be compared
      $cast(apb_pkt1,exp_apb1.clone());
      // Stored expected Output that should be compared
      $cast(ahb_pkt,sent.clone());
      if (sent.HWRITE) begin
        // Pushing the expected data in queue
        `uvm_info(get_type_name(),"Expected APB Packet Pushed in Que",UVM_NONE)
        apb_que.push_back(apb_pkt);
        if (sent.HSIZE == 3) begin
          apb_que.push_back(apb_pkt1);
          prob = 1;
        end
        else begin
          prob = 0;
        end
      end
      else begin
        `uvm_info(get_type_name(),"Actual AHB Packet Pushed in Que",UVM_NONE)
        ahb_que_act.push_back(ahb_pkt);
        if (sent.HSIZE == 3) begin //
          prob = 1; // we want another packet to be pushed with only haddr incre
        end
        else begin
          prob = 0;
        end

      end
    end
  endfunction

  // =========================================
  // Popping data from que and then
  // Compare the data with Actual AHB packet
  // =========================================
  virtual function void write_rpkt(apb_seq_item rpkt); //apb side 
    //###########################
    // Golden data for bridge rsp
    //###########################

    
    if (rpkt.PREADY && rpkt.PENABLE) begin
      exp_ahb.HADDR  = rpkt.PADDR;
      exp_ahb.HREADY = rpkt.PREADY;
      exp_ahb.HRESP =  rpkt.PSLVERR;
      exp_ahb1.HADDR  = rpkt.PADDR - 4; //thisss
      exp_ahb1.HREADY = rpkt.PREADY; //
      exp_ahb1.HRESP = rpkt.PSLVERR; //
      //if (prob) begin //hsize 3
      if (cmn_cfg.ahb_cfg.ahb_sz == 3) begin
        exp_ahb.HRDATA = {rpkt.PRDATA,prev}; 
        prev = rpkt.PRDATA;
        cnt++;
      end
      else begin
        exp_ahb.HRDATA = {rpkt.PRDATA, rpkt.PRDATA}; 
      end
    
      //Stored expected Output that should be compared
      $cast(ahb_pkt,exp_ahb.clone());
      $cast(ahb_pkt1,exp_ahb1.clone()); // thissss
      //Stored expected Output that should be compared
      $cast(apb_pkt,rpkt.clone());
      if (rpkt.PWRITE) begin
        `uvm_info(get_type_name(),"Actual APB Packet Pushed in Que",UVM_NONE)
        apb_que_act.push_back(apb_pkt);
      end
      else begin//if read
        
           if (cmn_cfg.ahb_cfg.ahb_sz == 3) begin
          if (cnt%2 == 0) begin //twice data written
            // Pushing the expected data in queue
            exp_ahb.HADDR  = rpkt.PADDR - 4;
            $cast(ahb_pkt,exp_ahb.clone());
            `uvm_info(get_type_name(),"Expected AHB Packet Pushed in Que",UVM_NONE)
            ahb_que.push_back(ahb_pkt); //put in ahb_queu here issueeee //1

          end
        end
        else begin //hsize 0,1,2
          // Pushing the expected data in queue
          `uvm_info(get_type_name(),"Expected AHB Packet Pushed in Que",UVM_NONE)
          ahb_que.push_back(ahb_pkt);
        end
      end
    end
  endfunction

  // =============================
  // Main Phase Method
  // =============================
  virtual task main_phase(uvm_phase phase);
    super.main_phase(phase);
    // wait till match, mismatch count equals the no of packets sent
    `uvm_info(get_type_name(),"Main Phase Started",UVM_NONE)
    // wait for contition to match
    done.wait_trigger(); 
    #50;
    //##########################
    // Checking APB Master RSP
    //##########################
  
    if (apb_que.size() == apb_que_act.size()) begin //writes
      size = apb_que.size();
      for (int i = 0; i < size; i++) begin
        apb_pkt = apb_que_act.pop_front();
        exp_apb = apb_que.pop_front();
        `uvm_info(get_type_name(),"\nActual APB Packet",UVM_NONE)
        apb_pkt.print();
        `uvm_info(get_type_name(),"\nExpected APB Packet",UVM_NONE)
        exp_apb.print();
        `uvm_info(get_type_name(),"APB Packets Popped",UVM_NONE)
        if (apb_pkt.compare(exp_apb)) begin
          `uvm_info(get_type_name(), "Comparison Successful", UVM_NONE)
          match = match + 1;
        end
        else begin
          `uvm_info(get_type_name(), "Comparison not Successful", UVM_NONE)
          mismatch = mismatch + 1;
        end
      end
    end
    else begin
      `uvm_error(get_type_name(),"No More Data in queue")
    end
    //###########################
    // Checking AHB Slave RSP
    //###########################
    //read case comapre ahbs (expected vs actual)
    if (ahb_que.size() == ahb_que_act.size()) begin //ahb_queue not working
      size = ahb_que.size();
      for (int i = 0; i < size; i++) begin
        ahb_pkt = ahb_que_act.pop_front();
        exp_ahb = ahb_que.pop_front(); //
        `uvm_info(get_type_name(),"\nActual AHB Packet",UVM_NONE)
        ahb_pkt.print(); //null object 
        `uvm_info(get_type_name(),"\nExpected AHB Packet",UVM_NONE)
        exp_ahb.print();
        `uvm_info(get_type_name(),"AHB Packets Popped",UVM_NONE)
        if (ahb_pkt.compare(exp_ahb)) begin
          `uvm_info(get_type_name(), "Comparison Successful", UVM_NONE)
          match = match + 1;
        end
        else begin
          `uvm_info(get_type_name(), "Comparison not Successful", UVM_NONE)
          mismatch = mismatch + 1;
        end
      end
    end
    else begin 
      `uvm_error(get_type_name(),"No More Data in queue")
    end

    in_scb_evnt.trigger();
    `uvm_info(get_type_name(),"Main Phase Ended ...",UVM_NONE)

  endtask // main_phase acha see araam say akhri ahb addr exp and us say upar wala


  // =============================
  // Report Phase Method
  // =============================
  virtual function void report_phase (uvm_phase phase);
    //display no of matches and mismatches
    `uvm_info(get_type_name(), $sformatf("No. of matches : %0d \n No.of Mismatches : %0d",match,mismatch), UVM_NONE)
    if (mismatch != 0) begin
      `uvm_info(get_type_name(),"/*=================*/",UVM_NONE)
      `uvm_info(get_type_name(),"     TEST FAILED",UVM_NONE)
      `uvm_info(get_type_name(),"/*=================*/",UVM_NONE)
    end
    else begin
      `uvm_info(get_type_name(),"/*=================*/",UVM_NONE)
      `uvm_info(get_type_name(),"     TEST PASSED",UVM_NONE)
      `uvm_info(get_type_name(),"/*=================*/",UVM_NONE)
    end
  endfunction // report_phase

endclass

