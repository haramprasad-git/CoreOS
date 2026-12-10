#include <stdint.h>
#include "display.h"

extern void isr0(void);
extern void isr6(void);
extern void isr13(void);
extern void isr14(void);

typedef struct {
    __uint16_t offset_low;
    __uint16_t code_seg;
    __uint8_t ist;
    __uint8_t attr;
    __uint16_t offset_mid;
    __uint32_t offset_high;
    __uint32_t res;
} IDT_Entry __attribute__((packed));


void handle_interrupt(__uint16_t int_vector, __uint16_t err_code) {
    print("Interrupt occured\nVector : ");
    print_dec(int_vector);
    print("\nError code : ");
    print_dec(err_code);
}