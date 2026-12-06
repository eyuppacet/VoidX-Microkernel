#include <stdint.h>
#include "idt.h"
#include "io.h"

void kernel_main(void) {
    // VGA Metin Modu (Mavi Arka Plan)
    volatile uint16_t* vga_buffer = (uint16_t*)0xB8000;
    for(int i = 0; i < 80 * 25; i++) {
        vga_buffer[i] = (uint16_t) ' ' | ((uint16_t) 0x1F << 8);
    }

    char* msg = "VoidX Microkernel - IDT Test Ediliyor...";
    int i = 0;
    while(msg[i] != '\0') {
        vga_buffer[i] = (uint16_t) msg[i] | ((uint16_t) 0x1F << 8);
        i++;
    }

    // IDT'yi başlat
    init_idt();
    
    // Test: Bilerek sıfıra bölme hatası (isr0) tetikleyelim
    __asm__ volatile ("int $0");
}
