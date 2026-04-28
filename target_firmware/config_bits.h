// PIC18F14K50 Configuration Bit Settings
#ifndef CONFIG_BITS_H
#define CONFIG_BITS_H

// CONFIG1H
#pragma config FOSC = IRC        // Internal RC oscillator
#pragma config PLLEN = OFF       // PLL is under software control
#pragma config PCLKEN = ON       // Primary clock enabled
#pragma config FCMEN = OFF       // Fail-Safe Clock Monitor disabled
#pragma config IESO = OFF        // Oscillator Switchover mode disabled

// CONFIG2L
#pragma config PWRTEN = ON       // Power-up Timer enabled
#pragma config BOREN = SBORDIS   // Brown-out Reset enabled in hardware only (SBOREN is disabled)
#pragma config BORV = 19         // Brown-out Reset Voltage = 1.9V

// CONFIG2H
#pragma config WDTEN = OFF       // WDT is controlled by SWDTEN bit of the WDTCON register
#pragma config WDTPS = 32768     // Watchdog Timer Postscale 1:32768

// CONFIG3H
#pragma config HFOFST = ON       // HFINTOSC starts and settles before the CPU starts
#pragma config MCLRE = ON        // MCLR pin enabled; RE3 input pin disabled

// CONFIG4L
#pragma config STVREN = ON       // Stack full/underflow will cause Reset
#pragma config LVP = OFF         // Single-Supply ICSP disabled
#pragma config BBSIZ = OFF       // 512 words boot block size
#pragma config XINST = OFF       // Instruction set extension and Indexed Addressing mode disabled

// CONFIG5L - Code Protection
#pragma config CP0 = OFF, CP1 = OFF
// CONFIG5H - Boot Block / CPD
#pragma config CPB = OFF, CPD = OFF
// CONFIG6L - Write Protection
#pragma config WRT0 = OFF, WRT1 = OFF
// CONFIG6H - WRTB / WRTC / WRTD
#pragma config WRTB = OFF, WRTC = OFF, WRTD = OFF
// CONFIG7L - Table Read Protection
#pragma config EBTR0 = OFF, EBTR1 = OFF
// CONFIG7H - EBTRB
#pragma config EBTRB = OFF

#endif
