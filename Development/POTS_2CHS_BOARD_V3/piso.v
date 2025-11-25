module piso(output reg[1:0] dr,
            output reg[1:0] fsr,
	          output reg rdreq,
            
            input[15:0] data,
            input valid,
            input status,
	          input clk2m); 
           

reg[7:0] cnt=0;
reg [15:0] q = 15'b0;
reg[7:0] data0;
reg[7:0] data1;
reg[7:0] data2;

always @(posedge clk2m) 
begin
    if (cnt == 8'd0)
    begin
          rdreq = 1'b1;
		 end
     else if (cnt == 8'd1)
     begin
          rdreq = 1'b0;
          q = data;
          data0[7:0] = q[7:0];
          data1[7:0] = q[15:8];
     end
     else if (cnt == 8'd2)
     begin
         fsr = 2'b11;
     end
     else if (cnt > 8'd2  && cnt < 8'd11)
      begin   
          if (status)  
          begin
             data0[7:1]   <= data0[6:0]; 
             dr[0]    <= data0[7];
             
             data1[7:1]   <= data1[6:0]; 
             dr[1]    <= data1[7];
             
             fsr = 2'b00;
          end
          else 
            begin
               dr[1:0] <= 2'bzz;
            end
      end
      
      cnt = cnt +  8'd1; 
end


endmodule                     
