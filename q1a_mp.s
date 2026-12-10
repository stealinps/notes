PINSEL0     EQU     0x4002c000
FIO0DIR     EQU     0x2009c000
FIO0SET     EQU     0x2009c018
FIO0CLR     EQU     0x2009c01c
FIO0PIN     EQU     0x2009c014
FIO0MASK    EQU     0x2009c010

            ldr     r0,=PINSEL0
            ldr     r1,=0x0
            str     r1,[r0]

            ldr     r0,=FIO0DIR
            ldr     r1,=0x102
            str     r1,[r0]

            ldr     r1,[r0]
            mov     r1,#0x1112
            mvn     r1,r1
            ldr     r0,=FIO0MASK
            str     r1,[r0]

           


repeatwater 
            ldr     r0,=FIO0SET
            ldr     r1,=0x00000002
            str     r1,[r0]
            ;open valve
            ldr     r0,=FIO0PIN
            ldr     r1,[r0]
            ldr     r2,=0x00000100
            and     r1,r1,r2
            ;keep reading inputs
            cmp     r1,#0x00000010
            beq     waterfull
            b       repeatwater
waterfull   
            ldr     r0,=FIO0CLR
            ldr     r1,=0x2
            str     r1,[r0]

repeatheat  
            ldr     r0,=FIO0SET
            ldr     r1,=0x00000100
            str     r1,[r0]
            ;heat up
            ldr     r0,=FIO0PIN
            ldr     r1,[r0]
            ldr     r2,=0x00001000
            and     r1,r1,r2
            ;keep reading inputs
            cmp     r1,#0x1000
            beq     hightemp
            b       repeatheat
hightemp    
            ldr     r0,=FIO0CLR
            ldr     r1,=0x100
            str     r1,[r0]

            END
