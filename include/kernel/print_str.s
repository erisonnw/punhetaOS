.arch i386
.code32

.globl cursor
.section .text 
.globl print_str
print_str:     pushl %eax
               pushl %esi
               pushl %ecx

               cld
               movl cursor, %ecx
               movb $color, %ah

.print_loop:   lodsb
               orb %al, %al
               jz .print_done

               movw %ax, 0(%ecx)
               addl $2, %ecx
               jmp .print_loop
.print_done:
  movl %ecx, cursor
  popl %ecx
  popl %esi
  popl %eax
  ret

.set color, 0x0F
.set vga_video, 0xB8000

.section .data
cursor: .long vga_video
