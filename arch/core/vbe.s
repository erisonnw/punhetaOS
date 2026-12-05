.arch i386
.code16

.set VBE2_SIGN,          0x32424556   # ('V' | ('B' << 16) | ('E' << 8) | ('2' << 24))
.set VESA_SIGN,          0x41534556   # ('V' | ('E' << 16) | ('S' << 8) | ('A' << 24))

get_vbe_information:     movw %ds, %ax
                         movw %ax, %es
                         movw $super_vga_inf, %di

                         movl $VBE2_SIGN, %es:0(%di)
                         movw $0x4f00, %ax
                         int $0x10

                         cmpw $0x004f, %ax
                         jne .get_vbe_failed
                         cmpl $VESA_SIGN, %es:0(%di)
                         jne .get_vbe_failed
                         cmpw $0x0200, %es:0x04(%di)
                         jb .get_vbe_failed

                         movw %es:0x0e(%di), %si
                         movw %es:0x10(%di), %fs

.scan_list:              movw %fs:(%si), %cx
                         addw $2, %si
                         cmpw $0xffff, %cx
                         je .get_vbe_failed

                         movw %ds, %ax
                         movw %ax, %es
                         movw $super_vga_mod, %di

                         movw $0x4f01, %ax
                         int $0x10

                         cmpw $0x004f, %ax
                         jne .scan_list

                         movw %es:0(%di), %ax
                         testw $(1 << 4), %ax
                         jz .scan_list
                         testw $(1 << 7), %ax
                         jz .scan_list

                         movb %es:0x1B(%di), %al
                         cmpb $4, %al
                         je .check_resolution
                         cmpb $6, %al
                         jne .scan_list

.check_resolution:       cmpw $XResolution, %es:0x12(%di)
                         jne .scan_list
                         cmpw $YResolution, %es:0x14(%di)
                         jne .scan_list
                         cmpb $VBE_BPP, %es:0x19(%di)
                         jne .scan_list

.successfuly:            movw %es:0x10(%di), %ax
                         movw %ax, vbe_pitch

                         movl %es:0x28(%di), %eax
                         movl %eax, vbe_phybase

                         movw %cx, %bx
                         orw $0x4000, %bx
                         movw $0x4f02, %ax
                         int $0x10

                         cmpw $0x004f, %ax
                         jne .get_vbe_failed
                         ret

.get_vbe_failed:         movw $0x0003, %ax
                         int $0x10
                         ret


# Tabela do SuperVesa
super_vga_inf: .space 512
super_vga_mod: .space 256

# Resolução
.set XResolution, 1024
.set YResolution, 768
.set VBE_BPP, 8

vbe_pitch:     .word 0
vbe_phybase:   .long 0

                          







