module apb( pclk,prstn,paddr,penable,pselx,pwrite,pwdata,prdata,pready,pslverr);

//parameter declaration
parameter DATA_WIDTH=32;
parameter DEPTH =1024;
parameter ADDR_WIDTH=$clog2(DEPTH);

//states declaration
parameter IDLE_SATATE=3'b001;
parameter SETUP_STATE=3'b010;
parameter ACCESS_STATE=3'b100;

//port declaration
input pclk,prstn,pwrite,penable,pselx;
input [ADDR_WIDTH-1:0]paddr;
input [DATA_WIDTH-1:0]pwdata;
output reg [DATA_WIDTH-1:0]prdata;
output reg pready,pslverr;

//state declaration
reg [2:0]present_state,next_state;

//memory declaration
reg [DATA_WIDTH-1:0] mem[DEPTH-1:0];

integer i;

//state transition logic combinational

always@(*)begin
   next_state=present_state;
     
	 case(present_state)
        IDLE_SATATE:begin
           if(pselx==1'b1)
		     next_state=SETUP_STATE;
		   else 
		     next_state=IDLE_SATATE;
		end

		SETUP_STATE:begin
          if(pselx==1'b1 && penable==1'b1)
		    next_state=ACCESS_STATE;
		  else if(pselx==1'b0)
		    next_state=IDLE_SATATE;
		end

		ACCESS_STATE:begin
          if(pselx==1'b0)
		   next_state=IDLE_SATATE;
		  else if (pselx==1'b1 && penable==1'b0)
		   next_state=SETUP_STATE;
		end

		default:next_state=IDLE_SATATE;

	 endcase
    
end

   //state register update and reset logic

   always @(posedge pclk or negedge prstn)begin
     if(prstn==1'b0)begin
       present_state<=IDLE_SATATE;
	 end
	 else begin
      present_state<=next_state;
	 end
   end

  //output logic and memory operation

  always@(posedge pclk or negedge prstn)begin
     if(prstn==1'b0)begin
       //all reg type variables are reset 
	   prdata<={DATA_WIDTH{1'b0}};
	   pready<=1'b0;
	   pslverr<=1'b0;
       
	   //initializing memory
	    for(i=0; i<DEPTH;i=i+1)begin
         mem[i]<={DATA_WIDTH{1'b0}};
		end
	 end
     
	 else begin
       //default values 
	   pready<=1'b0;

	   case(present_state)
         IDLE_SATATE:begin
           pready<=1'b0;
		   pslverr<=1'b0;
		 end

		 SETUP_STATE:begin
           pready<=1'b0;
		   pslverr<=1'b0;
		 end

		 ACCESS_STATE:begin
          //in access state and vali transaction
		   if(pselx && penable)begin
		     pready<=1'b1;
			if(pwrite==1'b1)begin
			  mem[paddr]<=pwdata;
			  pslverr<=1'b0;
			end
			else begin
             prdata<=mem[paddr];
			 pslverr<=1'b0;
			end
		 end
	  end

	  default:begin
        pready<=1'b0;
		pslverr<=1'b0;
	  end
	 endcase
  end
 end

endmodule  

