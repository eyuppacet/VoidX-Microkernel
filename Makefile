CC = gcc
AS = nasm
LD = ld
CFLAGS = -m32 -ffreestanding -O2 -Wall -Wextra -fno-exceptions -fno-pie -fno-stack-protector -mno-sse -mno-sse2 -mno-mmx -msoft-float
LDFLAGS = -m elf_i386 -T linker.ld -no-pie

all: voidx.iso

boot.o: boot.asm
	$(AS) -f elf32 boot.asm -o boot.o

interrupt.o: interrupt.asm
	$(AS) -f elf32 interrupt.asm -o interrupt.o

kernel.o: kernel.c
	$(CC) $(CFLAGS) -c kernel.c -o kernel.o

idt.o: idt.c
	$(CC) $(CFLAGS) -c idt.c -o idt.o

kernel.bin: boot.o interrupt.o kernel.o idt.o linker.ld
	$(LD) $(LDFLAGS) -o kernel.bin boot.o interrupt.o kernel.o idt.o

voidx.iso: kernel.bin grub.cfg
	mkdir -p isodir/boot/grub
	cp kernel.bin isodir/boot/kernel.bin
	cp grub.cfg isodir/boot/grub/grub.cfg
	grub-mkrescue -o voidx.iso isodir

run: voidx.iso
	qemu-system-i386 -cdrom voidx.iso -display gtk -vga std

clean:
	rm -rf *.o *.bin *.iso isodir
