class base_seq extends uvm_sequence#(apb_tx);
  `uvm_object_utils(base_seq)
  apb_tx txQ[$],tx;

  function new(string name ="");
    super.new(name);
  endfunction
   
 task pre_body();
   `uvm_info("BASE_SEQ","pre body",UVM_NONE)
 endtask

 task body();
   `uvm_info("BASE_SEQ","body",UVM_NONE)
 endtask

  task post_body();
   `uvm_info("BASE_SEQ","post body",UVM_NONE)
 endtask
endclass

//------------------------
class n_wr_seq extends base_seq;
  `uvm_object_utils(n_wr_seq)

function new(string name ="");
    super.new(name);
  endfunction

  task body();
    repeat(common::num_tx)begin
      `uvm_do_with(req,{req.pwrite==WRITE_TX;})
	//  req.print();
	end
  endtask
endclass  
   
//-----------------------
class n_wr_rd_seq extends base_seq;
	`uvm_object_utils(n_wr_rd_seq)

  function new(string name ="");
    super.new(name);
  endfunction
	
   
	task body();
		repeat(common::num_tx)begin
			`uvm_do_with(req,{req.pwrite==WRITE_TX;})
			txQ.push_back(req);
		end
		repeat(common::num_tx)begin
			tx = txQ.pop_front();
			`uvm_do_with(req,{req.pwrite==READ_TX;req.paddr==tx.paddr;req.pwdata==0;})
		end
	endtask
endclass


//--------------------------------

class consec_n_wr_rd_seq extends base_seq;
	`uvm_object_utils(consec_n_wr_rd_seq)
 function new(string name ="");
    super.new(name);
  endfunction
	
	task body();
		repeat(common::num_tx)begin
			//write tx
			`uvm_do_with(req,{req.pwrite==WRITE_TX;})
			 txQ.push_back(req);
			 //read tx
			tx = txQ.pop_front();
			`uvm_do_with(req,{req.pwrite==READ_TX;req.paddr==tx.paddr;req.pwdata==0;})
		end
	endtask
endclass

