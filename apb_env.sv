class apb_env extends uvm_env;
  `uvm_component_utils(apb_env)
    
	apb_agent agent;
	apb_sbd  sbd;
	
  function new(string name="",uvm_component parent);
    super.new(name,parent);
  endfunction

 function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   agent=apb_agent::type_id::create("agent",this);
   sbd=apb_sbd::type_id::create("sbd",this);
  `uvm_info(get_type_name(),"build pahse",UVM_NONE)
 endfunction

 function void connect_phase(uvm_phase phase);
   `uvm_info(get_type_name(),"connect phase is excuted",UVM_NONE)
   //mon and sbd connection using the analysis connect method
   agent.mon.ap_port.connect(sbd.analysis_export);
 endfunction


endclass
