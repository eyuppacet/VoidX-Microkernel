# VoidX Microkernel

VoidX is a minimalist and secure Unix-based microkernel project developed from scratch using the C language and Assembly for the x86 architecture.

## 🚀 Project Goal
* Understand computer architecture and hardware control at the lowest level.
* Develop secure memory management and process isolation algorithms.
* Delve into the heart of the operating system to deepen knowledge in cybersecurity and exploit development.

## 🛠️ Architectural Goals
* **Microkernel Structure:** Drivers and file systems will run in user-space; the kernel will only handle IPC (inter-process communication) and basic memory management.
* **Language:** 95% Pure C, 5% Assembly.
* **Target:** x86 architecture.

## 📂 Current Progress
* [x] Bootloader setup (Multiboot with GRUB)
* [x] VGA Text Mode Driver (Direct memory access to 0xB8000)
* [x] Interrupt Descriptor Table (IDT) initialization
* [x] Basic Interrupt Handling (Tested with Divide-by-Zero exception)

## ⚙️ How to Build and Run
You need `gcc`, `nasm`, `ld`, and `qemu-system-i386` installed.

```bash
make
make run
