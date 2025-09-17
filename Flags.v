
module Flags(
              input[15:0]A,B,
              output reg overflowf,carryf,negf,zerof);
  
always@(*)
 begin
  if(A==B)
    zerof = 1;                                   
  else if(A<B)
    negf = 1;                                   
  else if(A[15]==1 && B[15]==1)
    overflowf = 1;                                   
  else if(A[15]==0 && B[15]==0)
    overflowf = 1;                                   
  else if(A[15:0] || B[15:0])
    carryf = 1;                                 
  else
   begin
     overflowf = 0;
     carryf = 0;
     negf = 0;
     zerof = 0;
   end
 end
 
endmodule

