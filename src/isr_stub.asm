bits 64

section .text
%macro stub 1
    %ifn (%1 == 8) || (%1 == 10) || (%1 == 11) || (%1 == 12) || (%1 == 13) ||(%1 == 14) ||
        push qword 0 ; dummy error code
    %endif
    push qword %1 ; interrupt vector
    jmp save_gen_reg
%endmacro

isr0:
    stub 0

isr6:
    stub 6

isr13:
    stub 13

isr14:
    stub 14

save_gen_reg:
    push rax
    push rbx
    push rcx
    push rdx
    push r8
    push r9
    push r10
    push r11
    push r12
    push r13
    push r14
    push r15

call_handler:
    extern handle_interrupt
    mov rdi, [rsp + 12 * 8] ; interrept vector
    mov rsi, [rsp + 13 * 8] ; error code
    call handle_interrupt