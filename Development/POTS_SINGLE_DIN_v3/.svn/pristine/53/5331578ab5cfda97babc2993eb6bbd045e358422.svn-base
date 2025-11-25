module div128( output reg div128,
             input clk_in
             ); 
           

reg [7:0] cnt = 0;
			  
always @(posedge clk_in) 
begin
     cnt  <= cnt+ 7'd1;
     div128 <= cnt[6];
     /**
     if (cnt == 8'd20)
       begin
          div128 <= ~div128; 
          cnt <= 8'd0;
       end
     else
       begin
          cnt <= cnt + 8'd1;
       end
      **/
end


endmodule          