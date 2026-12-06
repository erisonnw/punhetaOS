.arch i386
.code32

.globl clear_screen
clear_screen:      pushl %ecx
                   pushl %esi

                   movl $vga_video, cursor
                   xorl %ecx, %ecx

.screen_loop:      cmpl $(WIDTH * HEIGHT), %ecx
                   jge .loop_end

                   movl $empty_str, %esi
                   call print_str

                   incl %ecx
                   jmp .screen_loop

.loop_end:         movl $vga_video, cursor
                   popl %esi
                   popl %ecx
                   ret

.set WIDTH, 80
.set HEIGHT, 25
.set EMPTY, 0x0F20

.section .data
empty_str: .asciz " "
