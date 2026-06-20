class apb_drv extends uvm_driver#(apb_tx);
  `uvm_component_utils(apb_drv)
    
	virtual apb_intf vif;
   
  function new(string name="",uvm_component parent);
    super.new(name,parent);
  endfunction

   function void build_phase(uvm_phase phase);
    super.build_phase(phase);
     if(!uvm_config_db#(virtual apb_intf)::get(this,"","vif",vif))begin
			`uvm_fatal("DRIVER","PIF NOT RECEIVED")
		end

   endfunction

   task run_phase(uvm_phase phase);
     forever begin
       wait(vif.prstn==1);
	   seq_item_port.get_next_item(req);
	   drive_tx(req);
	  // req.print();
	   seq_item_port.item_done();
	 end
   endtask

   task drive_tx(apb_tx tx);
    `uvm_info(get_type_name(),"drive functionality started",UVM_NONE)
	@(vif.drv_cb);
	vif.drv_cb.pselx<=1'b1;
	vif.drv_cb.pwrite<=tx.pwrite;
	vif.drv_cb.paddr<=tx.paddr;
	vif.drv_cb.penable<=1'b0;
	if(tx.pwrite==WRITE_TX)
	  vif.drv_cb.pwdata<=tx.pwdata;
	else 
	    vif.drv_cb.pwdata<=0;
	  
		@(vif.drv_cb);//each transfer takes 2 clock cycles to complete

		vif.drv_cb.penable <= 1'b1;
		wait(vif.drv_cb.pready == 1'b1);
		if(tx.pwrite == READ_TX) 
		tx.prdata <= vif.drv_cb.prdata;

		@(vif.drv_cb);
		vif.drv_cb.pselx    <= 1'b0;
		vif.drv_cb.penable  <= 1'b0;
		vif.drv_cb.pwdata   <= 0;
		vif.drv_cb.paddr    <= 0; 

   endtask


endclass
