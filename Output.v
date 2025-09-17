module Output(
              input Mem_W,
              input [15:0] OUT,OUTPUT,      
              output reg [15:0] Output); 
always@(*)
     begin
       if (Mem_W==1)          
         Output = OUTPUT;               
       else
         Output = OUT;                 
      end
endmodule
