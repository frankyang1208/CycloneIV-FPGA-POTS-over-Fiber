module select( output reg   out,
            input           v1,
            input           v2,
            input           clk0,
            input           clk1
            ); 
           
always @(*) 
begin
    if (v1 == 1)
    begin
         out  = clk0;
    end
    else if (v2 == 1)
    begin
         out  = clk1;
    end
    else 
    begin
         out  = clk1;
    end
end


endmodule                     

