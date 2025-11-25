module div32_old( output reg div2,
					output reg div4,
             input clk
             ); 
           

reg [5:0] cnt1;
			  
always @(posedge clk) 
begin
    cnt1  <= cnt1+ 6'd1;
	  div2 <= cnt1[5];
	  div4 <= ~cnt1[5];
end


endmodule                     

