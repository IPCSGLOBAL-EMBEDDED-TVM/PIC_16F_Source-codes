#include <htc.h>

// Configuration bits for 20MHz crystal
__CONFIG(FOSC_HS & WDTE_OFF & PWRTE_ON & BOREN_ON & LVP_OFF & CPD_OFF & WRT_OFF & CP_OFF);

#define _XTAL_FREQ 20000000

void I2C_Init() {
    TRISC3 = 1; // SCL (RC3) as input
    TRISC4 = 1; // SDA (RC4) as input
    SSPCON = 0x28; // Enable MSSP, I2C Master mode
    SSPADD = 0x63; // 100kHz baud rate @ 20MHz
    SSPSTAT = 0x80; // Slew rate disabled
}

void I2C_Start() {
    SEN = 1; // Generate Start condition
    while(SEN);
}

void I2C_Stop() {
    PEN = 1; // Generate Stop condition
    while(PEN);
}

void I2C_Write(unsigned char data) {
    SSPBUF = data;
    while(SSPSTATbits.BF); // Wait for transmission to complete
    while(SSPCON2bits.ACKSTAT); // Wait for ACK (optional, depends on slave)
}

void main() {
    I2C_Init();
    while(1) {
        I2C_Start();
        I2C_Write(0xA0); // Slave Address (Write)
        I2C_Write(0xFF); // Data Byte
        I2C_Stop();
        __delay_ms(100);
    }
}
