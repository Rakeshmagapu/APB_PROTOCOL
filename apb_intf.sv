interface apb_intf(input logic pclk,prstn);
   logic[`ADDR_WIDTH-1:0]paddr;
   logic[`DATA_WIDTH-1:0]pwdata;
   logic[`DATA_WIDTH-1:0]prdata;
   logic pwrite,penable,pselx,pready,pslverr;


   clocking drv_cb @(posedge pclk);
      default input #1 output #1;
	  	output paddr;
		output pwdata;
		output pwrite,penable,pselx;
		input  prdata;
		input  pready,pslverr;
   endclocking
   
   clocking mon_cb@(posedge pclk);
     default input #1;
     input paddr;
	 input pwdata;
	 input pwrite,penable,pselx;
	 input prdata;
	input pready,pslverr;
   endclocking
 


endinterface
