AD0CR  EQU     0x40034000
       ldr     r1,=0x01000000
       ldr     r2,=AD0CR
       ldr     r3,[r2]
       orr     r3,r3,r1
AD0GDR EQU     0x40034004
       ldr     r1,=AD0GDR
       ldr     r2,[r1]
       ldr     r3,=0x0000FFF0
       and     r2,r2,r3
