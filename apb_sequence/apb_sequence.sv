class apb_sequence extends uvm_sequence#(apb_seq_item);
  `uvm_object_utils(apb_sequence)

  //apb_seq_item apb_item;
  apb_seq_item req;
  apb_seq_item rsp;
  //apb_seq_item apb_rsp;
  common_config cmn_cfg;
  uvm_event done;

  function new(string name="apb_sequence");
    super.new(name);
  endfunction

  virtual task body();
    //apb_item = apb_seq_item::type_id::create("apb_item");
    req = apb_seq_item::type_id::create("req");
    //apb_rsp  = apb_seq_item::type_id::create("apb_rsp");
    rsp  = apb_seq_item::type_id::create("apb_rsp");
    done     = uvm_event_pool::get_global("done");

    if (!uvm_config_db#(common_config)::get(get_sequencer(), "", "cmn_cfg", cmn_cfg))
      `uvm_fatal(get_type_name(), "Couldn't get common configurations")


    `uvm_info(get_type_name(), "Starting body task", UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("No of APB transactions: %0d", cmn_cfg.apb_cfg.apb_tr), UVM_NONE)


    repeat (cmn_cfg.apb_cfg.apb_tr) begin
      start_item(req); 

      //apb_rw_seq(rsp, req);
      finish_item(req);
      
      get_response(rsp);
      //apb_rw_seq(req);
      if (!rsp.PSEL) begin
      req.PRDATA  = 32'd0;
      req.PREADY  = 1'b0;
      req.PSLVERR = 1'b0; 
    end
    else begin
      logic [31:0] addr = rsp.PADDR;
      logic in_range = (addr >= 4096 && addr <= 8191);


      // === Access Phase Only (PENABLE = 1) ===
      if (rsp.PSEL) begin

        // WRITE ACCESS
        if (rsp.PWRITE) begin
          if (in_range) begin
            req.PREADY  = 1'b1;
            req.PSLVERR = 1'b0; 
          end
          else begin
            req.PREADY  = 1'b1;
            req.PSLVERR = 1'b1;
          end
        //end

        // READ ACCESS
        end else if (!rsp.PWRITE) begin
          if (in_range) begin
            req.PRDATA  = $random; 
            req.PREADY  = 1'b1;
            req.PSLVERR = 1'b0;
          end
          else begin
            req.PRDATA  = 32'd0; 
            req.PREADY  = 1'b1;
            req.PSLVERR = 1'b1;
          end
        end

      end // if PENABLE

      // Setup phase — don't do read/write yet
      else begin
        req.PREADY  = 1'b0;
        req.PSLVERR = 1'b0;
        req.PRDATA  = 32'd0;
      end

    end

   if(rsp.PENABLE) begin
      req.PREADY  = 1'b0;
      req.PSLVERR = 1'b0;
      req.PRDATA = 32'b0;
    end

    end 

    done.trigger(); 
    `uvm_info(get_type_name(), "Ending body task", UVM_NONE)

  endtask : body

endclass

