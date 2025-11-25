module div256(clk8,
          clk
             ); 
           
output clk8;

input clk;


//===============================================	                                                        
// ¼Ä´æÆ÷    
reg [7:0] pck_cyc;
reg clk8;



initial
begin
   pck_cyc = 8'd0;
end




          

always @(posedge clk) 
begin
        pck_cyc <= pck_cyc +  8'd1;
		  clk8 <= pck_cyc[7];
		  
        //if (pck_cyc==0)
        //    clk8 = 1'b1;
        //else if (pck_cyc == 1)
        //    clk8 = 1'b0; 
end		  
endmodule                     

