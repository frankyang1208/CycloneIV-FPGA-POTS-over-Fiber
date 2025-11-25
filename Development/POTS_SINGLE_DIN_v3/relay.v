module relay(
            output reg ioout,
            input ioin,
            input conn,
	    input clk);
           
initial
begin
   ioout = 0;
end



always @(posedge clk) 
begin
    ioout <= ioin & conn;
	// ioout <= ioin;
end    
endmodule                     
