#include "display.h"
extern void print(const char*);
extern void putchar(char);

unsigned int curser = 2240;

void putchar(char c) {
    volatile unsigned char *vga = (volatile unsigned char *)0xb8000;
    if (c == '\n') {
        for (; curser % 160 != 0; curser++);
        return;
    }
    
    vga[curser] = 0x0c00 + c;
    curser += 2;
}

void print(const char *str) {
    char c = str[0];
    int i = 0;
    while (c != '\0') {
        putchar(c);
        c = str[++i];
    }
}