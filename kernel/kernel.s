.arch i386
.code32

.global kmain
.section .text
kmain:     call clear_screen
           call idt_init

           /*
            * ud2                        #UD
            * movl $0, %eax; divl %eax   #DE
            * movw $0xffff, %ax
            * movw %ax, %ds              #GP
            */
hang:      cli
           hlt
           jmp hang

.include "print_str.s"
.include "print_hex.s"
.include "idt.s"
.include "clean_screen.s"

.section .data
kern32_init: .asciz "[KERN32] Kernel inicializado com sucesso!"; .byte 0x0A
