PINSEL0  EQU     0x4002C000
FIO0DIR  EQU     0x2009C000
FIO0MASK EQU     0x2009C010
FIO0PIN  EQU     0x2009C014

         ldr     r0,=PINSEL0
         ldr     r1,=0x00000000 ;set all as gpio
         str     r1,[r0]
         ;write  0x0 to PINSEL0

         ldr     r0,=FIO0DIR
         ldr     r1,=0x00000000 ;set all as input
         str     r1,[r0]

         ldr     r0,=FIO0MASK
         ldr     r2,=0xFFFFFDFF ;enable pin 9
         str     r2,[r0]

         ldr     r0,=FIO0PIN
         ldr     r1,[r0] ;read value in FIO0PIN
         mvn     r2,r2
         and     r1,r1,r2 ;only read value in that specific address specified in r2
         ;the and operation is redundant because mask already disable another pin then 9

