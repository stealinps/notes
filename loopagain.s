       mov     r0,#1
       mov     r1,#2
       mov     r2,#100

loop   
       add     r0,r1,r0
       cmp     r0,#10
       sublt   r2,r2,r1
       blt     loop
       lsrge   r2,r2,r1
       end
