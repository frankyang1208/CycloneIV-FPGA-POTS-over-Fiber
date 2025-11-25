module recv_4heads(
            output reg[7:0] data0,
            output reg[7:0] data1,
            output reg ready,
	          output reg sender,     
	          output reg[1:0] shk1,
	          output reg[1:0] shk2,
		        output reg io,
	          output reg v1,
	          output reg headdone,
	    
            input s,
            input rx,
	          input clk);
           
reg[7:0] cnt;
reg[7:0] qtail;
reg[31:0] q;
reg[1:0] tempshk1;
reg[1:0] tempshk2;
reg[7:0] tempdata0;
reg[7:0] tempdata1;

reg temp_con_out;

initial
begin
   cnt = 0;
   headdone = 0;
   ready = 0;
   v1= 0;
   shk1 = 2'b11; 
   shk2 = 2'b11; 
   io = 0;   
end



always @(posedge clk)  //recv 4 byte
begin
      q[31:0] <= {q[30:0],rx};
end


always @(posedge clk) 
begin
    if (s==0)
       v1 = 0;
    if (!headdone)
    begin
       if (q == 32'h7cd215d8) 
	     begin   
	         cnt = 31;  
	         headdone <= 1'b1; 
	         sender <= rx;
	         ready <= 0;
	         v1 = 1;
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
                  tempdata0[7:0] <= {tempdata0[6:0],rx};
                end
             else if (cnt >= 48 && cnt< 56)
                begin
                  tempdata1[7:0] <= {tempdata1[6:0],rx};
                end
            else if (cnt == 72)
                begin
                   temp_con_out <= rx;
                end
            else if (cnt >= 73 && cnt <81)
                begin
                  qtail[7:0] = {qtail[6:0],rx};
                end
            else if (cnt == 81)
                //begin
               //   if (qtail == 8'h1a)
                     begin
                        ready <= 1;
                        shk1 <= tempshk1;
                        shk2 <= tempshk2;
                        data0 <= tempdata0;
                        data1 <= tempdata1;
                        io <= temp_con_out;
                     end
                //  else 
                //    begin
                //       ready <= 0;
                //       io <= 0;
                //    end
               //end
            else  if (cnt>80) 
		        begin
		         headdone <= 0;
		        end
         end
         
         cnt = cnt +  8'd1;
end    

endmodule                     
