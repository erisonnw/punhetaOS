.code16
print16:        pushw %bx
                pushw %si
                pushw %ax

                movb $0x0e, %ah
                xorw %bx, %bx
                cld
.print_loop:    lodsb
                testb %al, %al
                jz print16_done
                int $0x10
                jmp .print_loop
print16_done:   popw %ax
                popw %si
                popw %bx
                ret

