.arch i386
.code32

.globl cursor
.section .text 
.globl print_hex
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
.print_done:   movl %ecx, cursor
               popl %ecx 
               popl %esi
               popl %eax
               ret

print_hex:     pushl %ecx
               pushl %eax

               movl $8, %ecx

.hex_loop:     roll $4, %edx
               movl %edx, %eax
               andl $0x0F, %eax

               cmpl $9, %eax
               jbe .number
               addl $7, %eax
.number:       addl $'0', %eax
               movb %al, 0(%edi)
               movb $0x0F, 1(%edi)
               addl $2, %edi

               loop .hex_loop

               popl %eax
               popl %ecx
               ret



.set color, 0x0F
.set vga_video, 0xB8000

.section .data
cursor: .long vga_video
