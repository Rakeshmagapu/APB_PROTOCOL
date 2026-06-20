class apb_tx extends uvm_sequence_item;
   rand bit[`ADDR_WIDTH-1:0]paddr;
   rand bit [`DATA_WIDTH-1:0]pwdata;
   rand  wr_en_type pwrite; //to differentiate the write amd read
   bit [`DATA_WIDTH-1:0]prdata;
   
   
  `uvm_object_utils_begin(apb_tx)
     `uvm_field_enum(wr_en_type, pwrite,UVM_ALL_ON)
	 `uvm_field_int(paddr,UVM_ALL_ON)
	 `uvm_field_int(pwdata,UVM_ALL_ON)
	 `uvm_field_int(prdata,UVM_ALL_ON)
  `uvm_object_utils_end
 

   function new(string name="");
      super.new(name);
   endfunction

endclass
