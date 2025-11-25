module div2( output reg div2,
             input clk
             ); 
           

reg[1:0] cnt;
			  
always @(posedge clk) 
begin
     cnt  <= cnt+ 2'b1;
	   div2 <= cnt[0];
end


endmodule 