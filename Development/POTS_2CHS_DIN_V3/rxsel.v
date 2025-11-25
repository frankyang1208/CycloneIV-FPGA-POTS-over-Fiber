module rxsel( 
					     output reg      sender,
					     output reg[1:0] rx_ch1_shk,
					     output reg[1:0] rx_ch2_shk,
					     output reg      io,
               
               input           sender_new,
               input[1:0]      ch1_shk_new, 
               input[1:0]      ch2_shk_new,
               input           io2,
               input           v2,
               input           v1,
               input           sender_old,
               input[1:0]      ch1_shk_old, 
               input[1:0]      ch2_shk_old,
               input           io1
             ); 
           
always @(*) 
begin
    if (v1 == 1 && v2 == 0)
    begin
         sender = sender_old;
         rx_ch1_shk =  ch1_shk_old;
         rx_ch2_shk =  ch2_shk_old;
         io = io1;
    end
    else if (v2 == 1 && v1 == 0)
    begin
         sender = sender_new;
         rx_ch1_shk =  ch1_shk_new;
         rx_ch2_shk =  ch2_shk_new;
          io = io2;
    end
    else 
    begin
         sender = 1'b1;
         rx_ch1_shk =  2'b11;
         rx_ch2_shk =  2'b11;
         io = 1'bz;
    end
end


endmodule                     

