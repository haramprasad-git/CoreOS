# CoreOS

CoreOS is a small operating system project for learning working of an Operating System. It is an early-stage educational project, not a general-purpose operating system.


## Requirements

You will need:

- `make`
- GCC and the GNU linker (`ld`)
- NASM
- GRUB utilities, including `grub-mkrescue`
- `xorriso` (used by `grub-mkrescue` to create the ISO)
- QEMU's x86_64 system emulator (`qemu-system-x86_64`)

On Debian or Ubuntu, install the tools with:

```sh
sudo apt update
sudo apt install build-essential nasm grub-pc-bin grub-common xorriso qemu-system-x86
```

Package names can differ on other Linux distributions. Install the equivalent compiler, assembler, GRUB, ISO, and QEMU packages for your system.

## Build and run

From the project directory, run:

```sh
make
```

The default target builds `build/coreos.iso` and launches it in QEMU. The `run` target does the same explicitly:

```sh
make run
```

To build the ISO without launching QEMU:

```sh
make build
```

To remove generated files and rebuild from scratch later:

```sh
make clean
```

The kernel sources and GRUB configuration are in `src/`. Build outputs are written to `build/`.

## Project layout

```text
src/
  boot.asm       Boot entry and CPU setup
  header.asm     Multiboot2 header
  linker.ld      Kernel linker script
  grub.cfg       GRUB boot menu
  C/             Kernel C sources and VGA display helpers
```

## Contributing

This project is intended for experimentation and learning. Feel free to open an issue or pull request with questions, fixes, or ideas.
