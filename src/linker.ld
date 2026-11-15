ENTRY (start) /* Entry to the program from start function */

SECTIONS {
    . = 1M; /* Places program at 1MiB mark as a convention*/

    .boot : {
        *(.multiboot_header)
    }

    .text : {
        *(.text)
    }
}