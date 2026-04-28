#include <xc.h>
#include "config_bits.h"

#define _XTAL_FREQ 8000000 // 8MHz (内部クロック)

void main(void) {
    // OSCCON: 内部オシレータを8MHzに設定
    OSCCONbits.IRCF = 0b110; // 8MHz
    
    // 全てのデジタル入出力をデジタルモードに設定
    ANSEL = 0;
    ANSELH = 0;
    
    // RC0 ピンを出力に設定
    TRISCbits.TRISC0 = 0;
    
    while(1) {
        LATCbits.LATC0 = 1;  // LED ON
        __delay_ms(500);
        LATCbits.LATC0 = 0;  // LED OFF
        __delay_ms(500);
    }
}
