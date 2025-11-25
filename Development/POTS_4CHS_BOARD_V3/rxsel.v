module rxsel( output reg[3:0] dr,
					     output reg[3:0] fsr,
					     output reg      sender,
					     output reg[1:0] rx_ch1_shk,
					     output reg[1:0] rx_ch2_shk,
					     output reg[1:0] rx_ch3_shk,
					     output reg[1:0] rx_ch4_shk,
               input           v2,
               input           sender_new,
               input[3:0]      dr_new, 
               input[3:0]      fsr_new, 
               input[1:0]      ch1_shk_new, 
               input[1:0]      ch2_shk_new,
               input[1:0]      ch3_shk_new,
               input[1:0]      ch4_shk_new,	
               
               input           v1,
               input           sender_old,
               input[3:0]      dr_old, 
               input[3:0]      fsr_old, 
               input[1:0]      ch1_shk_old, 
               input[1:0]      ch2_shk_old,
               input[1:0]      ch3_shk_old,
               input[1:0]      ch4_shk_old		
             ); 
           
always @(*) 
begin
    if (v1 == 1 && v2 == 0)
    begin
         dr  = dr_old;
         fsr = fsr_old;
         sender = sender_old;
         rx_ch1_shk =  ch1_shk_old;
         rx_ch2_shk =  ch2_shk_old;
         rx_ch3_shk =  ch3_shk_old;
         rx_ch4_shk =  ch4_shk_old;
    end
    else if (v2 == 1 && v1 == 0)
    begin
         dr  = dr_new;
         fsr = fsr_new;
         sender = sender_new;
         rx_ch1_shk =  ch1_shk_new;
         rx_ch2_shk =  ch2_shk_new;
         rx_ch3_shk =  ch3_shk_new;
         rx_ch4_shk =  ch4_shk_new;
    end
    else 
    begin
         dr  = 4'bzzzz;
         fsr = 4'bzzzz;
         sender = 1'b1;
         rx_ch1_shk =  2'b11;
         rx_ch2_shk =  2'b11;
         rx_ch3_shk =  2'b11;
         rx_ch4_shk =  2'b11;
    end
end


endmodule                     

