.code16
.arch i386
.set MMAP, 0x5000
.set SMAP, 0x534D4150

get_smmap:      xorw %ax, %ax
                movw %ax, %es
                movw $MMAP, %di

                xorl %ebx, %ebx
                xorw %bp, %bp

.smmap_loop:    movl $SMAP, %edx
                movl $20, %ecx
                movl $0xE820, %eax
                int $0x15
                jc .smmap_done

                cmpl $SMAP, %eax
                jne .smmap_done

                incw %bp
                addw $20, %di

                testl %ebx, %ebx
                jnz .smmap_loop

.smmap_done:    movw %bp, 0x4FFc
                ret
