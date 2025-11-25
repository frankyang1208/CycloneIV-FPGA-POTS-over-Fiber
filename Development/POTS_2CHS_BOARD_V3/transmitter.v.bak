module transmitter(output reg tx,
                   output reg rq,
             input valid,
             input [31:0] data,
             input[1:0] shk_ch1,
             input[1:0] shk_ch2,
             input[1:0] shk_ch3,
             input[1:0] shk_ch4,
             input fxs,
             input clk
             );  
           
reg[31:0] head = 32'h7cd215d8; 

reg[31:0] fifodata;
reg[7:0] data0;
reg[7:0] data1;  
reg[7:0] data2;
reg[7:0] data3;
reg[7:0] data4;

reg[15:0] crc;
reg[15:0] crc_tmp;
reg[7:0] data_in;
integer i,k;
reg feedback;
//reg start = 1'b0;

reg[10:0] cnt;

reg  even_bit = 1'b0;

always @(posedge clk) 
begin
    cnt = cnt +  11'd1;
	  if (cnt == 11'h500)
	  begin
	     cnt = 0;
	  end

end


always @(posedge clk)  
begin
    if (cnt < 32)   
           begin
           tx <=  head[31];
           head <= {head[30:0],head[31]};
           end
    else if (cnt == 32)
          begin
              tx <= fxs; 
              rq <= 1'b1;  // read request signal
              data0 <= {shk_ch4[1],shk_ch4[0], shk_ch3[1],shk_ch3[0], shk_ch2[1],shk_ch2[0],shk_ch1[1],shk_ch1[0]}; 
          end
    else if (cnt == 33)
         begin
            tx <= data0[1];  //shk1_ch1
            if (valid)
            begin
                fifodata <= data;
            end
            else 
            begin 
                fifodata <= 32'h55555555;
            end 
         end 
    else if (cnt == 34)
         begin
             tx <= data0[0];  //shk1_ch1 
             rq <= 1'b0; 
             crc_tmp <= 16'b0;    //触发器中的初始值十分重要 
             data1 <= fifodata[7:0];
             data2 <= fifodata[15:8];
             data3 <= fifodata[23:16];
             data4 <= fifodata[31:24]; 
         end
    else if (cnt == 35)  // Run CRC part
         begin
            tx <= data0[3];  //shk2_ch2
            for(k=0; k<5; k=k+1)
             begin
                 if (k==0)
                    data_in = data1;
                 else if (k==1)
                    data_in = data2; 
                 else if (k==2)
                    data_in = data3;
                 else if (k==3)
                    data_in = data4;
                 else if (k==4)
                    data_in = data0;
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
    else if (cnt == 36)
         begin
            tx <= data0[2];  //shk1_ch2
            crc <= crc_tmp;
         end
    else if (cnt == 37)
           tx <= data0[5];  //shk2_ch3
    else if (cnt == 38)
           tx <= data0[4];  //shk1_ch3
    else if (cnt == 39)
           tx <= data0[7];   //shk2_ch4
    else if (cnt == 40)
           tx <= data0[6];  //shk1_ch4 
    else if (cnt >=41 && cnt<49)
         begin
          tx <= data1[7];
          data1[7:0] <= {data1[6:0],data1[7]};
         end
    else if (cnt>=49 && cnt <57)
         begin
          tx <= data2[7];
          data2[7:0] <= {data2[6:0],data2[7]};
         end
    else if (cnt>=57 && cnt <65)
         begin
          tx <= data3[7];
          data3[7:0] <= {data3[6:0],data3[7]};
         end
    else if (cnt>=65 && cnt <73)
         begin
          tx <= data4[7];
          data4[7:0] <= {data4[6:0],data4[7]};
         end
    else if (cnt>=73 && cnt <89)
         begin
           tx <=  crc[15];
           crc <= {crc[14:0],crc[15]};
         end
    else 
        begin
         case (even_bit)
         1'b1:
            begin
            tx <= 0;
            even_bit <= 1'b0;
            end
         1'b0:
            begin
            tx <= 1;
            even_bit <= 1'b1; 
            end
         endcase
      end
end


endmodule                     