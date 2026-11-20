#include "display.h"
extern void print(const char*);
extern void putchar(char);
extern void print_dec(__UINT64_TYPE__);
extern void print_hex(__UINT64_TYPE__);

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

void print_dec(__UINT64_TYPE__ value) {
    char res[20];
    unsigned int i = 18; // res[19] is room for null character
    while (value > 0) {
        res[i--] = (value % 10) + '0';
        value /= 10;
    }
    print(res + i + 1);
}

void print_hex(__UINT64_TYPE__ value) {
    char res[16];
    unsigned int i = 14;
    while (value > 0) {
        char digit = (value % 16) + '0';
        if (digit > '9') {
            digit += 7; // alphabets starts 7 characters after numerals
        }
        res[i] = digit;
        value /= 16;
        i--;
    }
    print(res + i + 1);
}