subtitle "Microchip MPLAB XC8 C Compiler v3.10 (Free license) build 20250813170317 Og1 "

pagewidth 120

	opt flic

	processor	18F14K50
include "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc\18f14k50.cgen.inc"
getbyte	macro	val,pos
	(((val) >> (8 * pos)) and 0xff)
endm
byte0	macro	val
	(getbyte(val,0))
endm
byte1	macro	val
	(getbyte(val,1))
endm
byte2	macro	val
	(getbyte(val,2))
endm
byte3	macro	val
	(getbyte(val,3))
endm
byte4	macro	val
	(getbyte(val,4))
endm
byte5	macro	val
	(getbyte(val,5))
endm
byte6	macro	val
	(getbyte(val,6))
endm
byte7	macro	val
	(getbyte(val,7))
endm
getword	macro	val,pos
	(((val) >> (8 * pos)) and 0xffff)
endm
word0	macro	val
	(getword(val,0))
endm
word1	macro	val
	(getword(val,2))
endm
word2	macro	val
	(getword(val,4))
endm
word3	macro	val
	(getword(val,6))
endm
gettword	macro	val,pos
	(((val) >> (8 * pos)) and 0xffffff)
endm
tword0	macro	val
	(gettword(val,0))
endm
tword1	macro	val
	(gettword(val,3))
endm
tword2	macro	val
	(gettword(val,6))
endm
getdword	macro	val,pos
	(((val) >> (8 * pos)) and 0xffffffff)
endm
dword0	macro	val
	(getdword(val,0))
endm
dword1	macro	val
	(getdword(val,4))
endm
clrc   macro
	bcf	status,0
endm
setc   macro
	bsf	status,0
endm
clrz   macro
	bcf	status,2
endm
setz   macro
	bsf	status,2
endm
skipnz macro
	btfsc	status,2
endm
skipz  macro
	btfss	status,2
endm
skipnc macro
	btfsc	status,0
endm
skipc  macro
	btfss	status,0
endm
pushw macro
	movwf postinc1
endm
pushf macro arg1
	movff arg1, postinc1
endm
popw macro
	movf postdec1,f
	movf indf1,w
endm
popf macro arg1
	movf postdec1,f
	movff indf1,arg1
endm
popfc macro arg1
	movff plusw1,arg1
	decfsz fsr1,f
endm
skiprom24 macro arg1
	btfsc arg1,7
endm
	global	__ramtop
	global	__accesstop
# 52 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UEP0 equ 0F53h ;# 
# 160 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UEP1 equ 0F54h ;# 
# 268 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UEP2 equ 0F55h ;# 
# 376 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UEP3 equ 0F56h ;# 
# 484 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UEP4 equ 0F57h ;# 
# 592 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UEP5 equ 0F58h ;# 
# 700 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UEP6 equ 0F59h ;# 
# 808 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UEP7 equ 0F5Ah ;# 
# 916 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UEIE equ 0F5Bh ;# 
# 967 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UADDR equ 0F5Ch ;# 
# 1031 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UFRML equ 0F5Dh ;# 
# 1101 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UFRMH equ 0F5Eh ;# 
# 1141 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UEIR equ 0F5Fh ;# 
# 1192 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UIE equ 0F60h ;# 
# 1248 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UCFG equ 0F61h ;# 
# 1308 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UIR equ 0F62h ;# 
# 1364 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
USTAT equ 0F63h ;# 
# 1415 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
UCON equ 0F64h ;# 
# 1466 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SRCON0 equ 0F68h ;# 
# 1537 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SRCON1 equ 0F69h ;# 
# 1599 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
CM2CON0 equ 0F6Bh ;# 
# 1669 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
CM2CON1 equ 0F6Ch ;# 
# 1731 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
CM1CON0 equ 0F6Dh ;# 
# 1801 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SSPMSK equ 0F6Fh ;# 
# 1806 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SSPMASK equ 0F6Fh ;# 
# 1939 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SLRCON equ 0F76h ;# 
# 1971 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
WPUA equ 0F77h ;# 
# 2004 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
WPUB equ 0F78h ;# 
# 2043 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
IOCA equ 0F79h ;# 
# 2088 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
IOCB equ 0F7Ah ;# 
# 2127 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
ANSEL equ 0F7Eh ;# 
# 2172 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
ANSELH equ 0F7Fh ;# 
# 2210 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PORTA equ 0F80h ;# 
# 2309 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PORTB equ 0F81h ;# 
# 2417 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PORTC equ 0F82h ;# 
# 2711 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
LATA equ 0F89h ;# 
# 2753 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
LATB equ 0F8Ah ;# 
# 2819 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
LATC equ 0F8Bh ;# 
# 2931 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TRISA equ 0F92h ;# 
# 2936 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
DDRA equ 0F92h ;# 
# 3013 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TRISB equ 0F93h ;# 
# 3018 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
DDRB equ 0F93h ;# 
# 3143 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TRISC equ 0F94h ;# 
# 3148 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
DDRC equ 0F94h ;# 
# 3365 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
OSCTUNE equ 0F9Bh ;# 
# 3435 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PIE1 equ 0F9Dh ;# 
# 3506 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PIR1 equ 0F9Eh ;# 
# 3577 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
IPR1 equ 0F9Fh ;# 
# 3648 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PIE2 equ 0FA0h ;# 
# 3714 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PIR2 equ 0FA1h ;# 
# 3780 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
IPR2 equ 0FA2h ;# 
# 3846 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
EECON1 equ 0FA6h ;# 
# 3912 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
EECON2 equ 0FA7h ;# 
# 3919 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
EEDATA equ 0FA8h ;# 
# 3926 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
EEADR equ 0FA9h ;# 
# 3988 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
RCSTA equ 0FABh ;# 
# 3993 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
RCSTA1 equ 0FABh ;# 
# 4198 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TXSTA equ 0FACh ;# 
# 4203 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TXSTA1 equ 0FACh ;# 
# 4454 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TXREG equ 0FADh ;# 
# 4459 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TXREG1 equ 0FADh ;# 
# 4466 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
RCREG equ 0FAEh ;# 
# 4471 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
RCREG1 equ 0FAEh ;# 
# 4478 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SPBRG equ 0FAFh ;# 
# 4483 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SPBRG1 equ 0FAFh ;# 
# 4490 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SPBRGH equ 0FB0h ;# 
# 4497 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
T3CON equ 0FB1h ;# 
# 4604 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TMR3 equ 0FB2h ;# 
# 4611 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TMR3L equ 0FB2h ;# 
# 4618 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TMR3H equ 0FB3h ;# 
# 4625 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
ECCP1AS equ 0FB6h ;# 
# 4707 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PWM1CON equ 0FB7h ;# 
# 4777 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
BAUDCON equ 0FB8h ;# 
# 4782 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
BAUDCTL equ 0FB8h ;# 
# 4943 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PSTRCON equ 0FB9h ;# 
# 4987 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
REFCON0 equ 0FBAh ;# 
# 4992 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
VREFCON0 equ 0FBAh ;# 
# 5083 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
REFCON1 equ 0FBBh ;# 
# 5088 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
VREFCON1 equ 0FBBh ;# 
# 5219 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
REFCON2 equ 0FBCh ;# 
# 5224 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
VREFCON2 equ 0FBCh ;# 
# 5321 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
CCP1CON equ 0FBDh ;# 
# 5403 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
CCPR1 equ 0FBEh ;# 
# 5410 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
CCPR1L equ 0FBEh ;# 
# 5417 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
CCPR1H equ 0FBFh ;# 
# 5424 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
ADCON2 equ 0FC0h ;# 
# 5495 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
ADCON1 equ 0FC1h ;# 
# 5542 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
ADCON0 equ 0FC2h ;# 
# 5661 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
ADRES equ 0FC3h ;# 
# 5668 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
ADRESL equ 0FC3h ;# 
# 5675 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
ADRESH equ 0FC4h ;# 
# 5682 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SSPCON2 equ 0FC5h ;# 
# 5744 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SSPCON1 equ 0FC6h ;# 
# 5814 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SSPSTAT equ 0FC7h ;# 
# 6035 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SSPADD equ 0FC8h ;# 
# 6042 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
SSPBUF equ 0FC9h ;# 
# 6049 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
T2CON equ 0FCAh ;# 
# 6120 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PR2 equ 0FCBh ;# 
# 6125 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
MEMCON equ 0FCBh ;# 
# 6230 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TMR2 equ 0FCCh ;# 
# 6237 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
T1CON equ 0FCDh ;# 
# 6340 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TMR1 equ 0FCEh ;# 
# 6347 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TMR1L equ 0FCEh ;# 
# 6354 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TMR1H equ 0FCFh ;# 
# 6361 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
RCON equ 0FD0h ;# 
# 6494 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
WDTCON equ 0FD1h ;# 
# 6522 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
OSCCON2 equ 0FD2h ;# 
# 6554 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
OSCCON equ 0FD3h ;# 
# 6633 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
T0CON equ 0FD5h ;# 
# 6703 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TMR0 equ 0FD6h ;# 
# 6710 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TMR0L equ 0FD6h ;# 
# 6717 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TMR0H equ 0FD7h ;# 
# 6724 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
STATUS equ 0FD8h ;# 
# 6795 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
FSR2 equ 0FD9h ;# 
# 6802 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
FSR2L equ 0FD9h ;# 
# 6809 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
FSR2H equ 0FDAh ;# 
# 6816 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PLUSW2 equ 0FDBh ;# 
# 6823 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PREINC2 equ 0FDCh ;# 
# 6830 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
POSTDEC2 equ 0FDDh ;# 
# 6837 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
POSTINC2 equ 0FDEh ;# 
# 6844 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
INDF2 equ 0FDFh ;# 
# 6851 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
BSR equ 0FE0h ;# 
# 6858 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
FSR1 equ 0FE1h ;# 
# 6865 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
FSR1L equ 0FE1h ;# 
# 6872 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
FSR1H equ 0FE2h ;# 
# 6879 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PLUSW1 equ 0FE3h ;# 
# 6886 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PREINC1 equ 0FE4h ;# 
# 6893 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
POSTDEC1 equ 0FE5h ;# 
# 6900 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
POSTINC1 equ 0FE6h ;# 
# 6907 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
INDF1 equ 0FE7h ;# 
# 6914 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
WREG equ 0FE8h ;# 
# 6926 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
FSR0 equ 0FE9h ;# 
# 6933 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
FSR0L equ 0FE9h ;# 
# 6940 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
FSR0H equ 0FEAh ;# 
# 6947 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PLUSW0 equ 0FEBh ;# 
# 6954 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PREINC0 equ 0FECh ;# 
# 6961 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
POSTDEC0 equ 0FEDh ;# 
# 6968 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
POSTINC0 equ 0FEEh ;# 
# 6975 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
INDF0 equ 0FEFh ;# 
# 6982 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
INTCON3 equ 0FF0h ;# 
# 7074 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
INTCON2 equ 0FF1h ;# 
# 7144 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
INTCON equ 0FF2h ;# 
# 7261 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PROD equ 0FF3h ;# 
# 7268 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PRODL equ 0FF3h ;# 
# 7275 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PRODH equ 0FF4h ;# 
# 7282 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TABLAT equ 0FF5h ;# 
# 7291 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TBLPTR equ 0FF6h ;# 
# 7298 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TBLPTRL equ 0FF6h ;# 
# 7305 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TBLPTRH equ 0FF7h ;# 
# 7312 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TBLPTRU equ 0FF8h ;# 
# 7321 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PCLAT equ 0FF9h ;# 
# 7328 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PC equ 0FF9h ;# 
# 7335 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PCL equ 0FF9h ;# 
# 7342 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PCLATH equ 0FFAh ;# 
# 7349 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
PCLATU equ 0FFBh ;# 
# 7356 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
STKPTR equ 0FFCh ;# 
# 7430 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TOS equ 0FFDh ;# 
# 7437 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TOSL equ 0FFDh ;# 
# 7444 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TOSH equ 0FFEh ;# 
# 7451 "C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8\pic\include\proc/pic18f14k50.h"
TOSU equ 0FFFh ;# 
	debug_source C
	FNROOT	_main
	global	_LATCbits
_LATCbits	set	0xF8B
	global	_TRISCbits
_TRISCbits	set	0xF94
	global	_ANSELH
_ANSELH	set	0xF7F
	global	_ANSEL
_ANSEL	set	0xF7E
	global	_OSCCONbits
_OSCCONbits	set	0xFD3
; #config settings
	config pad_punits      = on
	config apply_mask      = off
	config ignore_cmsgs    = off
	config default_configs = off
	config default_idlocs  = off
	config FOSC = "IRC"
	config PLLEN = "OFF"
	config PCLKEN = "ON"
	config FCMEN = "OFF"
	config IESO = "OFF"
	config PWRTEN = "ON"
	config BOREN = "SBORDIS"
	config BORV = "19"
	config WDTEN = "OFF"
	config WDTPS = "32768"
	config HFOFST = "ON"
	config MCLRE = "ON"
	config STVREN = "ON"
	config LVP = "OFF"
	config BBSIZ = "OFF"
	config XINST = "OFF"
	config CP0 = "OFF"
	config CP1 = "OFF"
	config CPB = "OFF"
	config CPD = "OFF"
	config WRT0 = "OFF"
	config WRT1 = "OFF"
	config WRTC = "OFF"
	config WRTB = "OFF"
	config WRTD = "OFF"
	config EBTR0 = "OFF"
	config EBTR1 = "OFF"
	config EBTRB = "OFF"
	file	"target_firmware\main.s"
	line	#
psect	cinit,class=CODE,delta=1,reloc=2
global __pcinit
__pcinit:
global start_initialization
start_initialization:

global __initialization
__initialization:
psect cinit,class=CODE,delta=1
global end_of_initialization,__end_of__initialization

;End of C runtime variable initialization code

end_of_initialization:
__end_of__initialization:
movlb 0
goto _main	;jump to C main() function
psect	cstackCOMRAM,class=COMRAM,space=1,noexec,lowdata
global __pcstackCOMRAM
__pcstackCOMRAM:
?_main:	; 1 bytes @ 0x0
??_main:	; 1 bytes @ 0x0
	ds   2
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    0
;!    Data        0
;!    BSS         0
;!    Persistent  0
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMRAM           95      2       2
;!    BANK0           160      0       0
;!    BANK1           256      0       0
;!    BANK2           256      0       0

;!
;!Pointer List with Targets:
;!
;!    None.


;!
;!Critical Paths under _main in COMRAM
;!
;!    None.
;!
;!Critical Paths under _main in BANK0
;!
;!    None.
;!
;!Critical Paths under _main in BANK1
;!
;!    None.
;!
;!Critical Paths under _main in BANK2
;!
;!    None.

;;
;;Main: autosize = 0, tempsize = 2, incstack = 0, save=0
;;

;!
;!Call Graph Tables:
;!
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (0) _main                                                 2     2      0       0
;!                                              0 COMRAM     2     2      0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 0
;! ---------------------------------------------------------------------------------
;!
;! Call Graph Graphs:
;!
;! _main (ROOT)
;!

;!Address spaces:

;!Name               Size   Autos  Total    Usage
;!BITCOMRAM           95      0       0      0.0%
;!BITBANK0           160      0       0      0.0%
;!BITBANK1           256      0       0      0.0%
;!BITBANK2           256      0       0      0.0%
;!BITBIGSFRh         107      0       0      0.0%
;!BITBIGSFRll         43      0       0      0.0%
;!BITBIGSFRlh         20      0       0      0.0%
;!COMRAM              95      2       2      2.1%
;!BANK0              160      0       0      0.0%
;!BANK1              256      0       0      0.0%
;!BANK2              256      0       0      0.0%
;!BIGRAM             767      0       0      0.0%
;!STACK                0      0       0      0.0%
;!DATA                 0      0       2      0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 6 in file "target_firmware/main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2
;;      Params:         0       0       0       0
;;      Locals:         0       0       0       0
;;      Temps:          2       0       0       0
;;      Totals:         2       0       0       0
;;Total ram usage:        2 bytes
;; This function calls:
;;		Nothing
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	text0,class=CODE,space=0,reloc=2,group=0
	file	"target_firmware/main.c"
	line	6
global __ptext0
__ptext0:
psect	text0
	file	"target_firmware/main.c"
	line	6
	
_main:
;incstack = 0
	callstack 31
	line	8
	
l806:
	movf	((c:4051))^0f00h,c,w	;volatile
	andlw	not (((1<<3)-1)<<4)
	iorlw	(06h & ((1<<3)-1))<<4
	movwf	((c:4051))^0f00h,c	;volatile
	line	11
	
l808:
	clrf	((c:3966))^0f00h,c	;volatile
	line	12
	
l810:
	clrf	((c:3967))^0f00h,c	;volatile
	line	15
	
l812:
	bcf	((c:3988))^0f00h,c,0	;volatile
	line	18
	
l814:
	bsf	((c:3979))^0f00h,c,0	;volatile
	line	19
	
l816:
	asmopt push
asmopt off
movlw  6
movwf	(??_main+0+1)^00h,c
movlw	19
movwf	(??_main+0)^00h,c
	movlw	174
u17:
decfsz	wreg,f
	bra	u17
	decfsz	(??_main+0)^00h,c,f
	bra	u17
	decfsz	(??_main+0+1)^00h,c,f
	bra	u17
asmopt pop

	line	20
	
l818:
	bcf	((c:3979))^0f00h,c,0	;volatile
	line	21
	
l820:
	asmopt push
asmopt off
movlw  6
movwf	(??_main+0+1)^00h,c
movlw	19
movwf	(??_main+0)^00h,c
	movlw	174
u27:
decfsz	wreg,f
	bra	u27
	decfsz	(??_main+0)^00h,c,f
	bra	u27
	decfsz	(??_main+0+1)^00h,c,f
	bra	u27
asmopt pop

	goto	l814
	global	start
	goto	start
	callstack 0
	line	23
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
psect	smallconst,class=SMALLCONST,space=0,reloc=2,noexec
global __psmallconst
__psmallconst:
	db	0
	db 0	; dummy byte at the end
	global	__smallconst
__smallconst	set	__psmallconst
	global	__mediumconst
__mediumconst	set	__psmallconst
	GLOBAL	__activetblptr
__activetblptr	EQU	0
	psect	intsave_regs,class=BIGRAM,space=1,noexec
	PSECT	rparam,class=COMRAM,space=1,noexec
	GLOBAL	__Lrparam
	FNCONF	rparam,??,?
	GLOBAL	___rparam_used
	___rparam_used EQU 1
	GLOBAL	___param_bank
	___param_bank EQU 0
GLOBAL	__Lparam, __Hparam
GLOBAL	__Lrparam, __Hrparam
__Lparam	EQU	__Lrparam
__Hparam	EQU	__Hrparam
	end
