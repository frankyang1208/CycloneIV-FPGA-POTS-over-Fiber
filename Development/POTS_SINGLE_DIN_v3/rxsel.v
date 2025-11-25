module rxsel( output reg[1:0] dr,
					     output reg[1:0] fsr,
					     output reg      sender,
					     output reg[1:0] rx_ch1_shk,
					     output reg[1:0] rx_ch2_shk,
					     output reg      io,
               input           v2,
               input           sender_new,
               input[1:0]      dr_new, 
               input[1:0]      fsr_new, 
               input[1:0]      ch1_shk_new, 
               input[1:0]      ch2_shk_new,
               input           io_new,
               input           v1,
               input           sender_old,
               input[1:0]      dr_old, 
               input[1:0]      fsr_old, 
               input[1:0]      ch1_shk_old, 
               input[1:0]      ch2_shk_old,
               input           io_old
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
         io    = io_old;
    end
    else if (v2 == 1 && v1 == 0)
    begin
         dr  = dr_new;
         fsr = fsr_new;
         sender = sender_new;
         rx_ch1_shk =  ch1_shk_new;
         rx_ch2_shk =  ch2_shk_new;
         io    = io_new;
    end
    else 
    begin
         dr  = 2'bzz;
         fsr = 2'bzz;
         sender = 1'b1;
			   io = 1'bz;
         rx_ch1_shk =  2'b11;
         rx_ch2_shk =  2'b11;
    end
end


endmodule                     

