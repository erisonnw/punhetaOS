.arch i386
.code32

.section .text
.globl print_hex

print_hex:     pushl %ecx
               pushl %eax

               movl $8, %ecx

.hex_loop:     roll $4, %edx
               movl %edx, %eax
               andl $0x0F, %eax

                cmpl $9, %eax
               jbe .nibble
               addl $7, %eax
.nibble:       addl $'0', %eax
               movb %al, 0(%edi)
               movb $0x0F, 1(%edi)
               addl $2, %edi

               loop .hex_loop

               popl %eax
               popl %ecx
               ret




             
