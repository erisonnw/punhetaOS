.arch i386
.code32

.global kmain
.section .text
kmain:     call clear_screen
           call idt_init
hang:      cli
           hlt
           jmp hang
.include "print32.s"
.include "idt.s"
.include "clean_screen.s"

.section .data
kern32_init: .asciz "[KERN32] Kernel inicializado com sucesso!"; .byte 0x0A
