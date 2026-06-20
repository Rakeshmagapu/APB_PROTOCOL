module apb_assertions(

   input pclk,
   input prstn,

   input pselx,
   input penable,
   input pwrite,

   input [31:0] paddr,
   input [31:0] pwdata,

   input pready

);

   // -------------------------------------------------
   // PENABLE should come after PSEL
   // -------------------------------------------------

   property penable_after_psel;

      @(posedge pclk)
      disable iff(!prstn)

      $rose(pselx) |=> (penable == 1'b1);

   endproperty

   APB_PENABLE_AFTER_PSEL :
   assert property(penable_after_psel)

   else
   $error("PENABLE not asserted after PSEL");



   // -------------------------------------------------
   // PSEL must stay high during PENABLE
   // -------------------------------------------------

   property psel_during_penable;

      @(posedge pclk)
      disable iff(!prstn)

      penable |-> pselx;

   endproperty

   APB_PSEL_DURING_PENABLE :
   assert property(psel_during_penable)

   else
   $error("PSEL low during PENABLE");



   // -------------------------------------------------
   // Address stable during transfer
   // -------------------------------------------------

   property paddr_stable;

      @(posedge pclk)
      disable iff(!prstn)

      (pselx && penable && !pready)
      |=> $stable(paddr);

   endproperty

   APB_PADDR_STABLE :
   assert property(paddr_stable)

   else
   $error("PADDR changed during transfer");



   // -------------------------------------------------
   // Write data stable during write transfer
   // -------------------------------------------------

   property pwdata_stable;

      @(posedge pclk)
      disable iff(!prstn)

      (pselx && penable && pwrite && !pready)
      |=> $stable(pwdata);

   endproperty

   APB_PWDATA_STABLE :
   assert property(pwdata_stable)

   else
   $error("PWDATA changed during transfer");



   // -------------------------------------------------
   // Transfer completion
   // -------------------------------------------------

   property transfer_complete;

      @(posedge pclk)
      disable iff(!prstn)

      (pselx && penable)
      |-> ##[1:5] pready;

   endproperty

   APB_TRANSFER_COMPLETE :
   assert property(transfer_complete)

   else
   $error("Transfer not completed");

endmodule
