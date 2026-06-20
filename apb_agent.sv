class apb_agent extends uvm_agent;
  `uvm_component_utils(apb_agent)
    
  apb_sqr sqr;
  apb_drv drv;
  apb_mon mon;
  apb_cov cov;



  function new (string name="",uvm_component parent);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  sqr=apb_sqr::type_id::create("sqr",this);
  drv=apb_drv::type_id::create("drv",this);
  mon=apb_mon::type_id::create("mon",this);
  cov=apb_cov::type_id::create("cov",this);
  endfunction

  function void connect_phase(uvm_phase phase);
   //drv and sqr connection
   drv.seq_item_port.connect(sqr.seq_item_export);
   //mon and cov
   mon.ap_port.connect(cov.analysis_export);
  endfunction
endclass

