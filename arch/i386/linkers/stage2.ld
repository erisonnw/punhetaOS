ENTRY(entry_i386)
OUTPUT_FORMAT(binary)
OUTPUT_ARCH(i386)

SECTIONS {
  . = 0x7e00;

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
