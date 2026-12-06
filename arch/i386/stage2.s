.arch i8086
.code16

.set START, 0x7e00
.set KERN32, 0x10000

.global entry_i386
.section .text
entry_i386:     cld
                xorw %ax, %ax
                movw %ax, %ds
                movw %ax, %es

                cli 
                xorw %ax, %ax
                movw %ax, %ss
                movw $START, %sp
                sti

                pushw %dx
                call fast_a20
                call get_smmap
                popw %dx

                //call get_vbe_information

lba_init:       movb $0x42, %ah
                movw $dap, %si
                int $0x13
                jc hang
               
                xorw %ax, %ax
                movw %ax, %es
                jmp gdt_init

.arch i386
.code32
pmode32:        movw $0x10, %ax
                movw %ax, %ds
                movw %ax, %es 
                movw %ax, %fs
                movw %ax, %gs
                movw %ax, %ss

                movl $0x90000, %esp
                ljmp $0x08, $KERN32

hang:           cli
                hlt
                jmp hang

dap:            .byte 0x10
                .byte 0x00
                .word 0x0008
                .word 0x0000
                .word 0x1000
                .quad 5
                 

.include        "print16.inc"
.include        "a20.s"
.include        "gdtr.s"
.include        "e820.s"
#.include        "vbe.s"

.space 2048 - (. - entry_i386), 0
