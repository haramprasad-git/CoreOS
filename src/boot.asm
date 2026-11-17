global start
bits 32

section .bss

    align 4096
p4_table:
    resb  4096
p3_table:
    resb  4096
p2_table:
    resb  4096


section .text:
start:
    mov   eax, p3_table ; Load address of p3_table to eax
    or    eax, 0b11 ; Sets the LSB (metadata)
    mov   [p4_table + 0], eax

    mov   eax, p2_table
    or    eax, 0b11
    mov   [p3_table + 0], eax

    ; Mapping level 2 table to pages
    mov   ecx, 0
    map_p2_table:
        mov   eax, 0x200000 ; 2MiB page
        mul   ecx
        or    eax, 0b10000011 ; Present, writable, and 2MiB page (PS)
        mov   [p2_table + 8 * ecx], eax
        inc   ecx
        cmp   ecx, 512 ; No of entries = 4096 / 8
        jne   map_p2_table
