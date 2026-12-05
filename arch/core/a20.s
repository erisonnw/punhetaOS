.code16

fast_a20:     inb $0x92, %al
              testb $2, %al
              jnz after

              orb $2, %al
              andb $0xFE, %al
              outb %al, $0x92
after:        ret 
