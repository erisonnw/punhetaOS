.arch i8086
.code16

.set START, 0x0500
.set KERN32, 0x7e00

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

                call fast_a20
                call get_smmap
                call get_vbe_information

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

.include        "print16.inc"
.include        "a20.s"
.include        "gdtr.s"
.include        "e820.s"
.include        "vbe.s"

.space 2024 - (. - entry_i386), 0
