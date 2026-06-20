class apb_sbd extends uvm_scoreboard;
	`uvm_component_utils(apb_sbd)
	
	function new (string name="",uvm_component parent);
     super.new(name,parent);
	endfunction

	apb_tx tx;
	bit[`DATA_WIDTH-1:0] mem [`DEPTH-1:0];

	uvm_analysis_imp#(apb_tx,apb_sbd) analysis_export;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		analysis_export = new("analysis_export",this);
	endfunction

	virtual function void write(apb_tx t);
		tx = t;
		if(tx.pwrite == WRITE_TX)
				mem[tx.paddr] = tx.pwdata;
		else
		begin
			if(mem[tx.paddr] == tx.prdata)begin
				common::num_matches++;
			end
			else 
			begin
				common::num_mismatches++;
			end
		end
	endfunction

	function void report_phase(uvm_phase phase);
		//final report printing whether testcase pass os fail
		if(common::num_matches != 0 && common::num_mismatches == 0)
		begin
			$display("**************TESTCASE IS PASSED **************");
			$display("\tmatches :- %0d || mismathes :- %0d",common::num_matches,common::num_mismatches);
		end
		else
		begin
			$display("**************TESTCASE IS FAILED **************");
			$display("\tmatches :- %0d || mismathes :- %0d",common::num_matches,common::num_mismatches);
		end
	endfunction
endclass
