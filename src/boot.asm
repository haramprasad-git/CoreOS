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

section .rodata
gdt64:
    dq    0

.code: equ   $ - gdt64
    dq    (1 << 44) | (1 << 47) | (1 << 41) | (1 << 43) | (1 << 53)

.data: equ   $ - gdt64
    dq    (1 << 44) | (1 << 47) | (1 << 41)

.gdt_ptr:
    dw    .gdt_ptr - gdt64 - 1
    dq    gdt64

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

    ; Enable PAE
    mov   eax, cr4
    or    eax, 1 << 5 ; 5th bit controls PAE
    mov   cr4, eax

    ; Setting Page Table address
    mov   eax, p4_table
    mov   cr3, eax

    ; Enable long mode
    mov   ecx, 0xC0000080 ; Index of IA32_EFER register
    rdmsr ; Read MSR into EDX:EAX
    or    eax, 1 << 8 ; 8th bit is the Long Mode Enable bit
    wrmsr ; Write EAX value into MSR        

    ; Enable Paging
    mov   eax, cr0
    or    eax, 1 << 31 ; 31st bit is the Paging Enable bit
    or    eax, 1 << 16 ; Write protection is also respected by the kernel
    mov   cr0, eax
    
    ; Load Global Descriptor Table
    lgdt  [gdt64.gdt_ptr]

    mov   ax, gdt64.data
    mov   ss, ax
    mov   ds, ax
    mov   es, ax

    jmp   gdt64.code:long_mode_start

section .data
msg db "Hello world!", 0x00


section .text
bits 64
long_mode_start:
    extern print
    extern print_dec

    mov rdi, msg
    sub rsp, 8
    call print
    add rsp, 8

    mov rdi, 13
    sub rsp, 8
    call print_dec
    add rsp, 8

    hlt