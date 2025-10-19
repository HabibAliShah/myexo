ENTRY(_start)

/* High-half virtual base and low physical load address */
KERNEL_VMA = 0xffffffff80000000;
KERNEL_LMA = 0x00100000; /* 1 MiB */

PHDRS {
  kernel PT_LOAD FLAGS(7);  /* R | W | X in one segment is fine for now */
}

SECTIONS {
  /* place the kernel in the higher half */
  . = KERNEL_VMA;

  /* a single loadable segment with an explicit physical load address */
  .kernel : AT(KERNEL_LMA) {
    *(.text .text.*)
    *(.rodata .rodata.*)
    *(.data .data.*)
    *(.bss .bss.* COMMON)
  } :kernel
}
