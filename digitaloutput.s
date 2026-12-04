PINSEL0  EQU     0x4002C000
FIO0DIR  EQU     0x2009C000
FIO0MASK EQU     0x2009C010
FIO0SET  EQU     0x2009C018
FIO0CLR  EQU     0x2009C01C
FIO0PIN  EQU     0x2009C014

         ldr     r0,=PINSEL0
         ldr     r1,=0x00000000
         str     r1,[r0]
         ;write  0x0 to PINSEL0
         ;set pins as GPIO

         ldr     r0,=FIO0DIR
         ldr     r1,=0x3C0 ; bits 6-9 = 1 -> outputs
         str     r1,[r0]
         ;set pins as Output

         ldr     r0,=FIO0MASK
         ldr     r1,=0xFFFFFC3F ; enable only P0.6-P0.9 (bit=0 -> enabled)
         str     r1,[r0]
         ;enable pins
         
         ldr     r0,=FIO0SET
         ldr     r1,=0xFFFFFFFF ; masked pins ignore this; P0.6-P0.9 go high
         str     r1,[r0]
         ;turn   on
         
         ldr     r0,=FIO0CLR
         ldr     r1,=0xFFFFFFFF
         str     r1,[r0]
         ;turn   off
         
         ldr     r0,=FIO0PIN
         ldr     r1,=0x000003C0
         str     r1,[r0]
         ;turn   on
         
         ldr     r0,=FIO0PIN
         ldr     r1,=0x00000000
         str     r1,[r0]
         ;turn   off

