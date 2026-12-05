#include "display.h"
extern void kernel_main();

void kernel_main() {
    
    while (1) {
        __asm__ volatile ("hlt");
    }
    
}