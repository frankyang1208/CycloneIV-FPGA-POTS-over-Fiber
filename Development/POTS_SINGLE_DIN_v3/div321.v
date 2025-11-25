module div321( output reg div32,
             input clk_in
             ); 
           

reg [4:0] cnt;
			  
always @(posedge clk_in) 
begin
    cnt  <= cnt+ 5'd1;
	  div32 <= ~cnt[4];
end


endmodule                     

