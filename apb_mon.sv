class apb_mon extends uvm_monitor;
  `uvm_component_utils(apb_mon)
    
   apb_tx tx;
   uvm_analysis_port#(apb_tx)ap_port;

   virtual  apb_intf vif;
   
  function new(string name="",uvm_component parent);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
	if(!uvm_config_db#(virtual apb_intf)::get(this,"","vif",vif))begin
     `uvm_fatal("moniror","PIF NOT RECEIVED")
	end
	ap_port=new("ap_port",this);
  endfunction

  task run_phase(uvm_phase phase);
  `uvm_info(get_type_name(),"monitor functionality started",UVM_NONE)

    forever begin
     @(vif.mon_cb);
	 if(vif.mon_cb.pselx && vif.mon_cb.penable)begin
          wait(vif.mon_cb.pready==1'b1);
		  tx=apb_tx::type_id::create("tx");
		  tx.pwrite=wr_en_type'(vif.mon_cb.pwrite);
		  tx.paddr=vif.mon_cb.paddr;
		  if(tx.pwrite==WRITE_TX)begin
           tx.pwdata=vif.mon_cb.pwdata;
		   tx.prdata=0;
		  end
		  else begin
            tx.prdata=vif.mon_cb.prdata;
			tx.pwdata=0;
		  end
         
		 ap_port.write(tx);
		 tx.print();
	 end
	end
  endtask

endclass
