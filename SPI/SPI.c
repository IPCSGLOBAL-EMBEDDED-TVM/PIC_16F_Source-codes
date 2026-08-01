#include <htc.h>

// Configuration Bits for HI-TECH C
__CONFIG(FOSC_XT & WDTE_OFF & PWRTE_OFF & BOREN_OFF & LVP_OFF);

// Custom precise millisecond delay function for HI-TECH C Lite Mode
void Custom_Delay_ms(unsigned int ms) {
    unsigned int i;
    unsigned char j;
    for(i = 0; i < ms; i++) {
        // This internal loop takes exactly 1 millisecond at 4MHz
        for(j = 0; j < 110; j++) {
            asm("nop"); // Assembly No-Operation to consume clock cycles safely
        }
    }
}

void SPI_Master_Init(void) {
    // 1. Configure Pin Directions
    TRISC3 = 0;                 // SCK as Output
    TRISC4 = 1;                 // SDI as Input
    TRISC5 = 0;                 // SDO as Output
    
    // 2. Configure SSPSTAT Register
    SMP = 0;                    // Input data sampled at middle of data output time
    CKE = 1;                    // Transmit occurs on transition from active to Idle clock state
    
    // 3. Configure SSPCON Register
    CKP = 0;                    // Idle state for clock is a low level
    SSPM3 = 0;                  // SPI Master mode, clock = Fosc/4 (1MHz)
    SSPM2 = 0;
    SSPM1 = 0;
    SSPM0 = 0;
    SSPEN = 1;                  // Enable synchronous serial port
}

void SPI_Write(char data) {
    char flush_buffer;
    SSPBUF = data;              // Load data into buffer and start transmission
    while(!BF);                 // Wait until transmission is complete (Buffer Full flag)
    flush_buffer = SSPBUF;      // Read SSPBUF to clear the BF flag
}

void main(void) {
    SPI_Master_Init();          // Initialize PIC16F877A as SPI Master
    
    while(1) {
        SPI_Write(0x0A);        // Transmit Hex value 0x0A
        Custom_Delay_ms(200);   // Standardized safe delay invocation
        
        SPI_Write(0x55);        // Transmit Hex value 0x55
        Custom_Delay_ms(200);
        
        SPI_Write(0xF0);        // Transmit Hex value 0xF0
        Custom_Delay_ms(200);
    }
}
