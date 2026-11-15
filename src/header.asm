MAGIC equ 0xe85250d6
MODE equ 0

section .multiboot_header   
header_start:
    dd MAGIC ; multiboot 2 magic number
    dd MODE ; protected mode
    dd (header_end - header_start)
    dd 0x1000000000 - (MAGIC + MODE + (header_end - header_start))

    ; end tags
    dw 0 ; type
    dw 0 ; flags
    dd 8 ; size
header_end:
