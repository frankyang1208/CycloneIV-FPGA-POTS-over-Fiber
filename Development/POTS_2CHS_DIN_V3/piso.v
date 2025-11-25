module piso(output reg[1:0] dr,
            output reg[1:0] fsr,
	          output reg rdreq2,
	          output reg rdreq1,
	          
            input[15:0] data,
            input valid2,
            input valid1,
            input sel,
            input status,
            input clk2m
	          ); 
           

reg[7:0] cnt=0;
reg [15:0] q = 15'b0;
reg[7:0] data0;
reg[7:0] data1;
reg[7:0] data2;

always @(posedge clk2m) 
begin
     if (cnt == 8'd0)
     begin
          if (sel==1 && valid1)
             rdreq1 <= 1'b1;
          else if (sel==0 && valid2)
             rdreq2 <= 1'b1;
		 end
     else if (cnt == 8'd1)
     begin
          q <= data;
          if (sel==1)
             rdreq1 <= 1'b0;
          else if (sel==0)
             rdreq2 <= 1'b0;
     end
     else if (cnt == 8'd2)
     begin
         fsr = 2'b11;
         data0[7:0] <= q[7:0];
         data1[7:0] <= q[15:8];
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
