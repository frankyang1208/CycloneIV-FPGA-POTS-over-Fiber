module recv_4heads(
            output reg[15:0] data,
	          output reg[1:0] shk1,
	          output reg[1:0] shk2,
	          output reg  sender,
	          output reg  ready,
	          output reg  v1,
		        output reg  headdone,
 		        output reg  io,

		        input s,
            input rx,
	    input clk);
           
  
             
reg[7:0] cnt;
reg[7:0] qtail;
reg[7:0] data0;
reg[7:0] data1;
reg[31:0] q;
reg[1:0] tempshk1;
reg[1:0] tempshk2;
reg temp_con_out;

//reg headdone;

initial
begin
   cnt = 0;
   headdone = 0;
   ready = 0;
   v1 = 1'b0;
   shk1 = 2'b11; 
   shk2 = 2'b11;
   io = 1'b0;   
end



always @(posedge clk)  //recv 4 byte
begin
      q[31:0] = {q[30:0],rx};
end


always @(posedge clk) 
begin
    if (s==0)
       v1 = 1'b0;
    if (!headdone)
    begin
       if (q == 32'h7cd215d8) 
	     begin   
	         cnt = 31;  
	         headdone = 1'b1; 
	         sender = rx;
	         ready = 0; 
	         v1 = 1'b1;
	     end
    end
    else 
        begin
             if (cnt == 32)
                tempshk1[1] <= rx;
             else if (cnt == 33)
                tempshk1[0] <= rx;
             else if (cnt == 34)
                tempshk2[1] <= rx;
             else if (cnt == 35)
                tempshk2[0] <= rx;
             else if (cnt >= 40 && cnt< 48)
                begin
                  data0[7:0] <= {data0[6:0],rx};
                end
             else if (cnt >= 48 && cnt< 56)
                begin
                  data1[7:0] <= {data1[6:0],rx};
                end
            else if (cnt == 72)
                begin
                   temp_con_out <= rx;
                end
            else if (cnt >= 73 && cnt <81)
                begin
                  qtail[7:0] <= {qtail[6:0],rx};
                end
            else if (cnt == 81)
                begin
                  if (v1==1)
                     begin
                        ready <= 1'b1;
                        data[15:0] <= {data1[7:0], data0[7:0]};
                        shk1 <= tempshk1;
                        shk2 <= tempshk2;
                        io <= temp_con_out;
                     end
                  else 
                    begin
                       ready <= 1'b0;
                       //data[7:0] <= 16'h5555;
                    end
               end
            else if (cnt == 82)
                ready <= 1'b0;
            else  if (cnt>81) 
		          begin
		            headdone <= 0;
		          end
         end
         
         cnt = cnt +  8'd1;
end    

endmodule                     
