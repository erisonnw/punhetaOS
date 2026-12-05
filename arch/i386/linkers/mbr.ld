ENTRY(_start)
OUTPUT_FORMAT(binary)
OUTPUT_ARCH(i386)

SECTIONS {
  . = 0x7c00;

  .text   : {   *(.text)    }
  .rodata : {   *(.rodata)  }
  .data   : {   *(.data)    }
  .bss    : {   *(.bss)     }

  /DISCARD/ : {
    *(.note*)
    *(.comment*)
    *(.eh_frame*)
    *(.gcc_except_table*)
    *(.debug*)
    *(.stab*)
    *(.line)
  }

}
