.arch i8086
.code16

.set     START,    0x7c00
.set     STAGE2,   0x7e00
.set     SEGMENT,  0x0000

.global  _start
.section .text

_start:     nop
            jmp mbr

mbr:        cld
            xorw %ax, %ax
            movw %ax, %ds
            movw %ax, %es

            cli
            xorw %ax, %ax
            movw %ax, %ss
            movw $START, %sp
            sti

            movb %dl, bootdr

lba_init:   movb bootdr, %dl
            movb $0x41, %ah
            movw $0x55aa, %bx
            int $0x13
            jc chs_init

            cmpw $0xaa55, %bx
            jne chs_init
            testw $1, %cx
            jz chs_init

            movb $0x42, %ah
            movw $dap, %si
            int $0x13
            jc chs_init

            movw $stage2_ok, %si
            call print16

            ljmp $SEGMENT, $STAGE2

chs_init:   movb bootdr, %dl
            movb $0x00, %ah
            int $0x13

            movw $SEGMENT, %ax
            movw %ax, %es
            movw $STAGE2, %bx

            xorw %ax, %ax
            movw $0x0202, %ax
            movw $0x0002, %cx
            movb $0x00, %dh
            movb bootdr, %dl
            int $0x13
            
            ljmp $SEGMENT, $STAGE2


bootdr:     .byte  0x80               # usar disco rígido (HDD)

dap:        .byte  0x10
            .byte  0x00 
            .word  0x0002
            .word  STAGE2
            .word  SEGMENT
            .quad  1

.include "print16.inc"

stage2_ok:  .asciz "[LBA] STAGE 2 salto concluido!\r\n"

.space   510 - (. - _start), 0
.byte    0x55, 0xaa
