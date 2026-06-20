class base_test extends uvm_test;
  `uvm_component_utils(base_test)
   
   apb_env env;

   function new(string name="",uvm_component parent);
    super.new(name,parent);
   endfunction

   function void build_phase(uvm_phase phase);
    super.build_phase(phase);
	env=apb_env::type_id::create("env",this);
	`uvm_info(get_type_name(),"build phase is excuted",UVM_NONE)
   endfunction

   function void start_of_simulation_phase(uvm_phase phase);
      uvm_top.print_topology();
   endfunction

  task run_phase(uvm_phase phase);
     base_seq seq;
	 seq=base_seq::type_id::create("seq");
	 phase.raise_objection(this);
	 phase.phase_done.set_drain_time(this,50);
	 //mapping sequencs on the sequencer
	 seq.start(env.agent.sqr);
	 phase.drop_objection(this);
  endtask
endclass

//---------------------------------------------------
class n_wr_test extends base_test;
	`uvm_component_utils(n_wr_test)
	
	 function new(string name="",uvm_component parent);
    super.new(name,parent);
   endfunction

	task run_phase(uvm_phase phase);
		n_wr_seq seq;
		seq = n_wr_seq::type_id::create("seq");
		phase.raise_objection(this);
		phase.phase_done.set_drain_time(this,50);
		//mapping sequences on the sequencer
		seq.start(env.agent.sqr);
		phase.drop_objection(this);
	endtask
endclass

//---------------------------------
class n_wr_rd_test extends base_test;
	`uvm_component_utils(n_wr_rd_test)

 function new(string name="",uvm_component parent);
    super.new(name,parent);
 endfunction

	task run_phase(uvm_phase phase);
		n_wr_rd_seq seq;
		seq = n_wr_rd_seq::type_id::create("seq");
		phase.raise_objection(this);
		phase.phase_done.set_drain_time(this,50);
		//mapping sequences on the sequencer
		seq.start(env.agent.sqr);
		phase.drop_objection(this);
	endtask
endclass


//--------------------------------
class consec_n_wr_rd_test extends base_test;
	`uvm_component_utils(consec_n_wr_rd_test)
 function new(string name="",uvm_component parent);
    super.new(name,parent);
 endfunction
	consec_n_wr_rd_seq seq;
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		seq = consec_n_wr_rd_seq::type_id::create("seq");
	endfunction
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
		phase.phase_done.set_drain_time(this,50);
		seq.start(env.agent.sqr);
		phase.drop_objection(this);
	endtask
endclass

