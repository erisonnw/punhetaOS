.arch i386
.code32

.global idt
.global idt_descriptor
.global idt_init

.section .text
isr_double_fault:
              cli
              pushal

              movw $0x10, %ax
              movw %ax, %ds
              movw %ax, %es

              movl $double_fault, %esi
              call print_str

.df_spin:     hlt
              jmp .df_spin

isr_general_protection:
              cli
              pushal

              movw $0x10, %ax
              movw %ax, %ds
              movw %ax, %es

              movl $error_code, %esi
              call print_str

              movl 32(%esp), %edx # Error Code
              movl cursor, %edi
              call print_hex
              movl %edi, cursor

              movl $eip_error, %esi
              call print_str

              movl 36(%esp), %edx # EIP
              movl cursor, %edi
              call print_hex
              movl %edi, cursor

.gp_spin:     hlt
              jmp .gp_spin

isr_invalid_opcode:
              cli
              pushal

              movw $0x10, %ax
              movw %ax, %ds
              movw %ax, %es

              movl $invalid_opcode, %esi
              call print_str

.ud_spin:     hlt
              jmp .ud_spin

isr_divide_error:
              cli 
              pushal

              movw $0x10, %ax
              movw %ax, %ds
              movw %ax, %es

              movl $divide_error, %esi
              call print_str

.de_spin:     hlt
              jmp .de_spin

isr_page_fault:
              cli
              pushal

              movw $0x10, %ax
              movw %ax, %ds
              movw %ax, %es

              movl $page_fault, %esi
              call print_str

              # Error Code
              movl 32(%esp), %edx
              movl cursor, %edi
              call print_hex
              movl %edi, cursor

              movl $eip_error, %esi
              call print_str

              # EIP
              movl 36(%esp), %edx
              movl cursor, %edi
              call print_hex 
              movl %edi, cursor

.pf_spin:     hlt
              jmp .pf_spin

handler_80:   iret

.macro IDT_ENTRY handler, vector
  movl $\handler, %eax
  movl %eax, %edx
  movl $idt + (\vector * 8), %edi

  andl $0xffff, %edx
  movw %dx, 0(%edi)   # Offset low
  movw $0x08, 2(%edi) # selector
  movb $0x00, 4(%edi) # reserved
  movb $0x8e, 5(%edi)  # type
  shrl $16, %eax
  movw %ax, 6(%edi)   # offset high
.endm

idt_build:    IDT_ENTRY isr_divide_error, 0
              IDT_ENTRY isr_invalid_opcode, 6
              IDT_ENTRY isr_double_fault, 8
              IDT_ENTRY isr_general_protection, 13
              IDT_ENTRY isr_page_fault, 14

              IDT_ENTRY handler_80, 0x80
              ret

idt_init:     call idt_build
              lidt idt_descriptor

              #int $0x80
              ret
idt_pic:
// ICW 1
1:            movb $0x11, %al
              outb %al, $0x20      # MASTER
              outb %al, $0x80
              outb %al, $0xa0      # SLAVE
              outb %al, $0x80
// ICW 2
2:            movb $0x20, %al
              outb %al, $0x21      # MASTER
              outb %al, $0x80
              movb $0x28, %al
              outb %al, $0xa1      # SLAVE
              outb %al, $0x80
// ICW 3
3:            movb $0x04, %al
              outb %al, $0x21      # MASTER
              outb %al, $0x80
              movb $0x02, %al
              outb %al, $0xa1      # SLAVE
              outb %al, $0x80
// ICW 4
4:            movb $0x01, %al
              outb %al, $0x21      # MASTER
              outb %al, $0x80
              outb %al, $0xa1      # SLAVE
              outb %al, $0x80

.interrupt:   movb $0xff, %al
              outb %al, $0x21      # MASTER
              outb %al, $0x80
              outb %al, $0xa1      # SLAVE
              outb %al, $0x80

.section .data
idt:          .space 256 * 8

.align 16
idt_descriptor:
              .word (256 * 8) - 1
              .long idt

divide_error:       .asciz "[IDT] EXCEPTION: Divide Error (#DE)"
invalid_opcode:     .asciz "[IDT] EXCEPTION: Invalid Opcode (#UD)"
double_fault:       .asciz "[IDT] EXCEPTION: Double Fault (#DF)"
error_code:         .asciz "[IDT] EXCEPTION: Error Code (#GP): "
page_fault:         .asciz "[IDT] EXCEPTION: Page Fault (#PF) Error: "
eip_error:          .asciz " | EIP: "
