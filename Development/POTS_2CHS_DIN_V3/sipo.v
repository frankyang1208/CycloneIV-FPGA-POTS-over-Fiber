module sipo( output reg[15:0] data,
             output reg wrreq,
	           output reg[1:0] fsx,

				     input din0,
             input din1,
             
             input clk2m
             ); 
           

reg[7:0] count;

reg[5:0] wcount;    //debug the dcfifo

always @(posedge clk2m) 
begin
     count = count +  8'd1; 
     if (count == 8'd0)
     begin
          fsx <= 2'b11;  
     end
     else 
     begin
         fsx <= 2'b00;
     end
end

always @(posedge clk2m)  
begin
    if (count >8'd0 && count < 8'd9)
    begin
        data[7:0] <= {data[6:0],din0};
        data[15:8] <= {data[14:8],din1};
    end 
    else if (count == 8'd9)
    begin
         wrreq <= 1'b1;
    end 
    else 
    begin
        wrreq <= 1'b0;
        data[15:0] <= 16'h0;
    end   
end


endmodule                     

