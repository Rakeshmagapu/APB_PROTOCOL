class apb_cov extends uvm_subscriber#(apb_tx);
  `uvm_component_utils(apb_cov)
   apb_tx tx;

   covergroup apb_cg;
    	ADDR_CP:coverpoint tx.paddr {
			bins ADR[] = {[0:`DEPTH-1]};
		}
		WR_EN_CP:coverpoint tx.pwrite {
			bins WRITE = {1'B1};
			bins READ  = {1'B0};
		}
		CROSS_CP:cross ADDR_CP,WR_EN_CP;
   endgroup

  function new(string name="",uvm_component parent);
   super.new(name,parent);
   apb_cg=new();
  endfunction

  virtual function void write(apb_tx t);
    $cast(tx,t);
	apb_cg.sample();
  endfunction
endclass
