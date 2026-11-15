default: run

.PHONY: default build run clean

build/header.o: src/header.asm
	mkdir -p build
	nasm -f elf64 -o build/header.o src/header.asm

build/boot.o: src/boot.asm
	mkdir -p build
	nasm -f elf64 -o build/boot.o src/boot.asm

build/kernel.bin: build/header.o build/boot.o src/linker.ld
	ld -n -o build/kernel.bin -T src/linker.ld build/header.o build/boot.o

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
