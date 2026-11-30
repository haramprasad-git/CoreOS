default: run

.PHONY: default build run clean

build/header.o: src/header.asm
	mkdir -p build
	nasm -f elf64 -o build/header.o src/header.asm

build/boot.o: src/boot.asm
	mkdir -p build
	nasm -f elf64 -o build/boot.o src/boot.asm

build/display.o: src/C/display.c
	gcc -o build/display.o -fno-stack-protector -c src/C/display.c 

build/kernel_main.o: src/C/kernel_main.c
	gcc -o build/kernel_main.o -fno-stack-protector -c src/C/kernel_main.c 

build/kernel.bin: build/header.o build/boot.o src/linker.ld build/display.o build/kernel_main.o
	ld -n -o build/kernel.bin -T src/linker.ld build/header.o build/boot.o build/display.o build/kernel_main.o

build/coreos.iso: build/kernel.bin src/grub.cfg
	mkdir -p build/isodir/boot/grub
	cp src/grub.cfg build/isodir/boot/grub/grub.cfg
	cp build/kernel.bin build/isodir/boot/kernel.bin
	grub-mkrescue -o build/coreos.iso build/isodir

build: build/coreos.iso

run: build/coreos.iso
	qemu-system-x86_64 -cdrom build/coreos.iso

clean:
	rm -rf build
