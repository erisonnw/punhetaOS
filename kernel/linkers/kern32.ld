ENTRY(kmain)
OUTPUT_FORMAT(binary)
OUTPUT_ARCH(i386)

SECTIONS {
  . = 0x10000;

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
