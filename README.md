# PIC16F877A - Project Name

> Embedded C project developed for the Microchip PIC16F877A microcontroller using MPLAB IDE and the HI-TECH C Compiler.

---

## Project Overview

This project demonstrates the implementation of **[Project Description]** on the **PIC16F877A** microcontroller.

Examples:
- LED Blinking
- LCD Interfacing
- UART Communication
- ADC
- PWM
- Timer Interrupts
- EEPROM
- I2C
- SPI

---

## Hardware Requirements

- PIC16F877A Microcontroller
- MPLAB IDE 8.x
- HI-TECH C Compiler
- PICKit 2 / PICKit 3 Programmer
- 20 MHz Crystal Oscillator
- Power Supply (5V)
- Breadboard / Development Board

---

## Software Requirements

- MPLAB IDE 8.x
- HI-TECH C Compiler
- Proteus (Optional for Simulation)

---

## Project Structure

```
Project_Name/
│
├── main.c
├── main.h
├── config.h
├── README.md
├── .gitignore
│
├── Drivers/
│   ├── lcd.c
│   ├── lcd.h
│   ├── uart.c
│   └── uart.h
│
├── Docs/
│   ├── Circuit.png
│   └── Datasheet.pdf
│
└── Project/
    ├── Project.mcp
    └── Project.mcw
```

---

## Features

- Written in Embedded C
- Modular source code
- Easy to understand
- Beginner friendly
- Compatible with MPLAB IDE 8.x
- Compatible with HI-TECH C Compiler

---

## Pin Configuration

| Peripheral | PIC Pin |
|------------|---------|
| LED | RB0 |
| Switch | RB1 |
| LCD RS | RD0 |
| LCD EN | RD1 |
| LCD Data | RD4-RD7 |

*(Modify according to your project.)*

---

## How to Build

1. Open the `.mcp` project in MPLAB IDE.
2. Ensure the HI-TECH C Compiler is selected.
3. Click **Build All**.
4. A `.hex` file will be generated.
5. Program the PIC16F877A using PICKit.

---

## Example Output

```
Power ON

↓

Initialize Hardware

↓

Run Main Loop

↓

Perform Application Task
```

---

## Learning Objectives

This project helps in understanding:

- GPIO
- Digital Input/Output
- Embedded C Programming
- MPLAB IDE
- HI-TECH Compiler
- PIC16F877A Architecture
- Peripheral Programming

---

## References

- PIC16F877A Datasheet
- MPLAB IDE User Guide
- HI-TECH C Compiler Manual

---

## Author

**Adhith D John**

Embedded Systems Engineer

---

## License

This project is released under the MIT License.