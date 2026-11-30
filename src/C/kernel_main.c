#include "display.h"
extern void kernel_main();

void kernel_main() {
    print("Integer and Hex");
    putchar('\n');
    print_dec(789456);
    putchar('\n');
    print_hex(789456);

    while (1) {
        __asm__ volatile ("hlt");
    }
    
}