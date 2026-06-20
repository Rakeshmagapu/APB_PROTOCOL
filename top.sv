module top;
  //commom signal declaration
   logic pclk,prstn;

  //interface instatiation
  apb_intf pif(pclk,prstn);

  //dut instatiation
  apb #(.DATA_WIDTH(`DATA_WIDTH),.ADDR_WIDTH(`ADDR_WIDTH),.DEPTH(`DEPTH))dut(
       .pclk(pif.pclk),
	   .prstn(pif.prstn),
	   .paddr(pif.paddr),
	   .penable(pif.penable),
	   .pselx(pif.pselx),
	   .pwrite(pif.pwrite),
	   .pwdata(pif.pwdata),
	   .prdata(pif.prdata),
	   .pready(pif.pready),
	   .pslverr(pif.pslverr)
  );

  apb_assertions APB_ASSERTIONS(

   .pclk(pclk),
   .prstn(prstn),

   .pselx(pif.pselx),
   .penable(pif.penable),
   .pwrite(pif.pwrite),

   .paddr(pif.paddr),
   .pwdata(pif.pwdata),

   .pready(pif.pready)

);

//clock generation
always #5 pclk=~pclk;
 
 //reset generation
  initial begin
   reset_signals();
   repeat(2)@(posedge pclk);
   prstn=1;
  end

  task reset_signals();
     	prstn       = 1'b0; //active low reset
		pclk        = 1'b0;
		pif.paddr   = 1'b0;
		pif.pwdata  = 1'b0;
		pif.pwrite  = 1'b0;
		pif.penable = 1'b0;
		pif.pselx   = 1'b0;
  endtask

  initial begin
   uvm_config_db#(virtual apb_intf)::set(null,
                                         "*",
										 "vif",
										 pif);
   run_test("n_wr_test");										 
  end
endmodule
