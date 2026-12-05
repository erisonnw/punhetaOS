.arch i386
.code16
gdt_init:     cli
              lgdt gdt_desc

              movl %cr0, %eax
              orl $1, %eax
              movl %eax, %cr0

              ljmp $0x08, $pmode32

.align 16
gdt_start:    .quad 0x0000000000000000        # null
              .quad 0x00cf9a000000ffff        # code segment
              .quad 0x00cf92000000ffff        # data segment
gdt_end:

.align 16
gdt_desc:     .word (gdt_end - gdt_start) - 1
              .long gdt_start

