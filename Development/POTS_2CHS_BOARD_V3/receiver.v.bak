module receiver(
      output reg  ready,
	    output reg  headdone,
      output reg[31:0] data,
	    output reg  sender,
	    output reg[1:0] shk1,
	    output reg[1:0] shk2,
	    output reg[1:0] shk3,
	    output reg[1:0] shk4,
	    output reg v2,
      input rx,
      input s,
	    input clk);
           
             
reg[7:0] cnt;
reg[7:0] qtail;
reg[31:0] q;
reg[7:0] data0;
reg[7:0] data1;
reg[7:0] data2;
reg[7:0] data3; 
reg[7:0] data4;   

reg[15:0] crc;
integer i,k;
reg feedback;
reg [15:0] crc_tmp;
reg[7:0] data_in;

initial
begin
   cnt = 0;
   headdone = 0;
   ready = 0;
   v2 = 0;
   shk1[1:0] = 2'b11; 
   shk2[1:0] = 2'b11; 
   shk3[1:0] = 2'b11; 
   shk4[1:0] = 2'b11; 
end



always @(posedge clk)  //recv 4 byte
begin
      q[31:0] = {q[30:0],rx};
end


always @(posedge clk) 
begin
    if (s==0)
       v2 = 1'b0;
    if (!headdone)
    begin
       if (q == 32'h7cd215d8) 
	     begin   
	         cnt = 31;  
	         headdone = 1'b1; 
	         ready = 0;
	         sender = rx;
	         v2 = 1'b1;
	     end
    end
    else 
        begin
             if (cnt == 32)
             begin
                data4[1] = rx;
             end
             else if (cnt == 33)
                data4[0] = rx;
             else if (cnt == 34)
                data4[3] = rx;
             else if (cnt == 35)
                data4[2] = rx;
             else if (cnt == 36)
                data4[5] = rx;
             else if (cnt == 37)
                data4[4] = rx;
             else if (cnt == 38)
                data4[7] = rx;
             else if (cnt == 39)
                data4[6] = rx;
             else if (cnt >= 40 && cnt< 48)
                begin
                  data0[7:0] <= {data0[6:0],rx};
                end
             else if (cnt >= 48 && cnt< 56)
                begin
                  data1[7:0] <= {data1[6:0],rx};
                end
             else if (cnt >= 56 && cnt< 64)
                begin
                  data2[7:0] <= {data2[6:0],rx};
                end
             else if (cnt >= 64 && cnt< 72)
                begin
                  data3[7:0] <= {data3[6:0],rx};
                end
             else if (cnt >= 72 && cnt <88)
                begin
                  crc[15:0] = {crc[14:0], rx};
                  crc_tmp = 16'b0;
                end
             else if (cnt == 88)
                begin
                  for(k=0; k<5; k=k+1)
                     begin
                        if (k==0)
                           data_in = data0;
                        else if (k==1)
                           data_in = data1; 
                        else if (k==2)
                           data_in = data2;
                        else if (k==3)
                           data_in = data3;
                        else if (k==4)
                           data_in = data4;
                     
                        for(i=7; i>=0; i=i-1)
                          begin
                            feedback     = crc_tmp[15] ^ data_in[i];
                            crc_tmp[15]  = crc_tmp[14];
                            crc_tmp[14]  = crc_tmp[13];
                            crc_tmp[13]  = crc_tmp[12];
                            crc_tmp[12]  = crc_tmp[11] ^ feedback;
                            crc_tmp[11]  = crc_tmp[10];
                            crc_tmp[10]  = crc_tmp[9];
                            crc_tmp[9]   = crc_tmp[8];
                            crc_tmp[8]   = crc_tmp[7];
                            crc_tmp[7]   = crc_tmp[6];
                            crc_tmp[6]   = crc_tmp[5];
                            crc_tmp[5]   = crc_tmp[4] ^ feedback;
                            crc_tmp[4]   = crc_tmp[3];
                            crc_tmp[3]   = crc_tmp[2];
                            crc_tmp[2]   = crc_tmp[1];
                            crc_tmp[1]   = crc_tmp[0];
                            crc_tmp[0]   = feedback;
                         end
                     end
                end
            else if (cnt == 89)
                begin
                    if (crc_tmp == crc)
                    begin
                         ready <= 1'b1; 
                         data[31:0] <= {data3[7:0], data2[7:0], data1[7:0], data0[7:0]}; 
                         shk1 <= data4[1:0];
                         shk2 <= data4[3:2];
                         shk3 <= data4[5:4];
                         shk4 <= data4[7:6];
                    end
                    else 
                         ready <= 1'b0; 
                end
			   else if (cnt == 90)
				     ready <= 1'b0;
         else  if (cnt>90) 
		           begin
		             headdone <= 0;
		            // ready <= 1'b0;
		           end
         end
         
         cnt = cnt +  8'd1;
end    

endmodule                     
