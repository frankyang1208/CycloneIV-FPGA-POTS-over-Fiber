module V1V2(output reg sel,
             input v1,
             input v2
             ); 
           

always @(*) 
begin
     if (v2==1)
     	  sel = 0;
     else if (v1==1)
     	  sel = 1;	  
end

endmodule 