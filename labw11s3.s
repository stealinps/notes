        AREA    MYCODE, CODE, READONLY
        ENTRY

        EXPORT  SystemInit
SystemInit
        BX      LR

        EXPORT  __main
__main
        ldr r0,=0x2009C020      ; FIO1DIR
        ldr r2,=0x00B40000      ; LED mask (P1.18, 20, 21, 23)
        str r2,[r0]             ; make the LED pins outputs

        ldr r7,=0x2009C038      ; FIO1SET
        ldr r8,=0x2009C03C      ; FIO1CLR
        ldr r1,=0x0000          ; counter

SHOW
        and r3,r1,#1            ; bit 0 -> P1.18
        lsl r3,r3,#18
        and r4,r1,#2            ; bit 1 -> P1.20
        lsl r4,r4,#19
        and r5,r1,#4            ; bit 2 -> P1.21
        lsl r5,r5,#19
        and r9,r1,#8            ; bit 3 -> P1.23
        lsl r9,r9,#20
        orr r3,r3,r4
        orr r3,r3,r5
        orr r3,r3,r9            ; r3 = pins that should be on

        str r2,[r8]             ; clear all 4 LEDs
        str r3,[r7]             ; set the LEDs for the current value

DELAY
        MOV r6,#0x0010
        MOVT r6,#0x0008
LOOP
        SUB r6,r6,#1
        CMP r6,#1
        BNE LOOP

        add r1,r1,#1            ; next value (only the low 4 bits are shown)
        B SHOW

        ALIGN
        END
