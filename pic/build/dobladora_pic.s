subtitle "Microchip MPLAB XC8 C Compiler v4.00 build 20260614213421 Og1 "

pagewidth 120
	processor	18F4550
include "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc\18f4550.cgen.inc"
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
# 54 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPDATA equ 0F62h ;# 
# 74 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPCFG equ 0F63h ;# 
# 151 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPEPS equ 0F64h ;# 
# 225 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPCON equ 0F65h ;# 
# 251 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRM equ 0F66h ;# 
# 258 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRML equ 0F66h ;# 
# 336 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRMH equ 0F67h ;# 
# 376 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UIR equ 0F68h ;# 
# 432 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UIE equ 0F69h ;# 
# 488 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEIR equ 0F6Ah ;# 
# 539 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEIE equ 0F6Bh ;# 
# 590 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
USTAT equ 0F6Ch ;# 
# 650 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UCON equ 0F6Dh ;# 
# 701 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UADDR equ 0F6Eh ;# 
# 765 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UCFG equ 0F6Fh ;# 
# 844 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP0 equ 0F70h ;# 
# 952 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP1 equ 0F71h ;# 
# 1060 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP2 equ 0F72h ;# 
# 1168 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP3 equ 0F73h ;# 
# 1276 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP4 equ 0F74h ;# 
# 1384 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP5 equ 0F75h ;# 
# 1492 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP6 equ 0F76h ;# 
# 1600 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP7 equ 0F77h ;# 
# 1708 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP8 equ 0F78h ;# 
# 1784 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP9 equ 0F79h ;# 
# 1860 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP10 equ 0F7Ah ;# 
# 1936 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP11 equ 0F7Bh ;# 
# 2012 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP12 equ 0F7Ch ;# 
# 2088 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP13 equ 0F7Dh ;# 
# 2164 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP14 equ 0F7Eh ;# 
# 2240 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP15 equ 0F7Fh ;# 
# 2316 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTA equ 0F80h ;# 
# 2455 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTB equ 0F81h ;# 
# 2565 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTC equ 0F82h ;# 
# 2707 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTD equ 0F83h ;# 
# 2828 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTE equ 0F84h ;# 
# 2975 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATA equ 0F89h ;# 
# 3075 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATB equ 0F8Ah ;# 
# 3187 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATC equ 0F8Bh ;# 
# 3265 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATD equ 0F8Ch ;# 
# 3377 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATE equ 0F8Dh ;# 
# 3429 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISA equ 0F92h ;# 
# 3434 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRA equ 0F92h ;# 
# 3627 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISB equ 0F93h ;# 
# 3632 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRB equ 0F93h ;# 
# 3849 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISC equ 0F94h ;# 
# 3854 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRC equ 0F94h ;# 
# 4003 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISD equ 0F95h ;# 
# 4008 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRD equ 0F95h ;# 
# 4225 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISE equ 0F96h ;# 
# 4230 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRE equ 0F96h ;# 
# 4327 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
OSCTUNE equ 0F9Bh ;# 
# 4386 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIE1 equ 0F9Dh ;# 
# 4470 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIR1 equ 0F9Eh ;# 
# 4554 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
IPR1 equ 0F9Fh ;# 
# 4638 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIE2 equ 0FA0h ;# 
# 4709 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIR2 equ 0FA1h ;# 
# 4780 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
IPR2 equ 0FA2h ;# 
# 4851 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EECON1 equ 0FA6h ;# 
# 4917 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EECON2 equ 0FA7h ;# 
# 4924 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EEDATA equ 0FA8h ;# 
# 4931 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EEADR equ 0FA9h ;# 
# 4938 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCSTA equ 0FABh ;# 
# 4943 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCSTA1 equ 0FABh ;# 
# 5148 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXSTA equ 0FACh ;# 
# 5153 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXSTA1 equ 0FACh ;# 
# 5404 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXREG equ 0FADh ;# 
# 5409 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXREG1 equ 0FADh ;# 
# 5416 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCREG equ 0FAEh ;# 
# 5421 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCREG1 equ 0FAEh ;# 
# 5428 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRG equ 0FAFh ;# 
# 5433 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRG1 equ 0FAFh ;# 
# 5440 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRGH equ 0FB0h ;# 
# 5447 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T3CON equ 0FB1h ;# 
# 5568 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3 equ 0FB2h ;# 
# 5575 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3L equ 0FB2h ;# 
# 5582 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3H equ 0FB3h ;# 
# 5589 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CMCON equ 0FB4h ;# 
# 5679 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CVRCON equ 0FB5h ;# 
# 5764 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1AS equ 0FB6h ;# 
# 5769 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1AS equ 0FB6h ;# 
# 5926 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1DEL equ 0FB7h ;# 
# 5931 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1DEL equ 0FB7h ;# 
# 6064 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BAUDCON equ 0FB8h ;# 
# 6069 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BAUDCTL equ 0FB8h ;# 
# 6244 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP2CON equ 0FBAh ;# 
# 6308 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2 equ 0FBBh ;# 
# 6315 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2L equ 0FBBh ;# 
# 6322 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2H equ 0FBCh ;# 
# 6329 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1CON equ 0FBDh ;# 
# 6334 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1CON equ 0FBDh ;# 
# 6491 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1 equ 0FBEh ;# 
# 6498 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1L equ 0FBEh ;# 
# 6505 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1H equ 0FBFh ;# 
# 6512 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON2 equ 0FC0h ;# 
# 6583 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON1 equ 0FC1h ;# 
# 6668 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON0 equ 0FC2h ;# 
# 6787 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRES equ 0FC3h ;# 
# 6794 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRESL equ 0FC3h ;# 
# 6801 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRESH equ 0FC4h ;# 
# 6808 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPCON2 equ 0FC5h ;# 
# 6870 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPCON1 equ 0FC6h ;# 
# 6940 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPSTAT equ 0FC7h ;# 
# 7188 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPADD equ 0FC8h ;# 
# 7195 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPBUF equ 0FC9h ;# 
# 7202 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T2CON equ 0FCAh ;# 
# 7300 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PR2 equ 0FCBh ;# 
# 7305 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
MEMCON equ 0FCBh ;# 
# 7410 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR2 equ 0FCCh ;# 
# 7417 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T1CON equ 0FCDh ;# 
# 7520 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1 equ 0FCEh ;# 
# 7527 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1L equ 0FCEh ;# 
# 7534 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1H equ 0FCFh ;# 
# 7541 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCON equ 0FD0h ;# 
# 7690 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
WDTCON equ 0FD1h ;# 
# 7718 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
HLVDCON equ 0FD2h ;# 
# 7723 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LVDCON equ 0FD2h ;# 
# 7988 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
OSCCON equ 0FD3h ;# 
# 8071 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T0CON equ 0FD5h ;# 
# 8141 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0 equ 0FD6h ;# 
# 8148 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0L equ 0FD6h ;# 
# 8155 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0H equ 0FD7h ;# 
# 8162 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
STATUS equ 0FD8h ;# 
# 8233 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2 equ 0FD9h ;# 
# 8240 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2L equ 0FD9h ;# 
# 8247 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2H equ 0FDAh ;# 
# 8254 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW2 equ 0FDBh ;# 
# 8261 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC2 equ 0FDCh ;# 
# 8268 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC2 equ 0FDDh ;# 
# 8275 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC2 equ 0FDEh ;# 
# 8282 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF2 equ 0FDFh ;# 
# 8289 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BSR equ 0FE0h ;# 
# 8296 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1 equ 0FE1h ;# 
# 8303 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1L equ 0FE1h ;# 
# 8310 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1H equ 0FE2h ;# 
# 8317 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW1 equ 0FE3h ;# 
# 8324 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC1 equ 0FE4h ;# 
# 8331 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC1 equ 0FE5h ;# 
# 8338 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC1 equ 0FE6h ;# 
# 8345 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF1 equ 0FE7h ;# 
# 8352 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
WREG equ 0FE8h ;# 
# 8359 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0 equ 0FE9h ;# 
# 8366 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0L equ 0FE9h ;# 
# 8373 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0H equ 0FEAh ;# 
# 8380 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW0 equ 0FEBh ;# 
# 8387 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC0 equ 0FECh ;# 
# 8394 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC0 equ 0FEDh ;# 
# 8401 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC0 equ 0FEEh ;# 
# 8408 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF0 equ 0FEFh ;# 
# 8415 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON3 equ 0FF0h ;# 
# 8507 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON2 equ 0FF1h ;# 
# 8584 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON equ 0FF2h ;# 
# 8701 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PROD equ 0FF3h ;# 
# 8708 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PRODL equ 0FF3h ;# 
# 8715 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PRODH equ 0FF4h ;# 
# 8722 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TABLAT equ 0FF5h ;# 
# 8731 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTR equ 0FF6h ;# 
# 8738 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRL equ 0FF6h ;# 
# 8745 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRH equ 0FF7h ;# 
# 8752 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRU equ 0FF8h ;# 
# 8761 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLAT equ 0FF9h ;# 
# 8768 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PC equ 0FF9h ;# 
# 8775 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCL equ 0FF9h ;# 
# 8782 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLATH equ 0FFAh ;# 
# 8789 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLATU equ 0FFBh ;# 
# 8796 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
STKPTR equ 0FFCh ;# 
# 8872 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOS equ 0FFDh ;# 
# 8879 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSL equ 0FFDh ;# 
# 8886 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSH equ 0FFEh ;# 
# 8893 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSU equ 0FFFh ;# 
# 54 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPDATA equ 0F62h ;# 
# 74 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPCFG equ 0F63h ;# 
# 151 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPEPS equ 0F64h ;# 
# 225 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPCON equ 0F65h ;# 
# 251 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRM equ 0F66h ;# 
# 258 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRML equ 0F66h ;# 
# 336 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRMH equ 0F67h ;# 
# 376 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UIR equ 0F68h ;# 
# 432 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UIE equ 0F69h ;# 
# 488 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEIR equ 0F6Ah ;# 
# 539 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEIE equ 0F6Bh ;# 
# 590 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
USTAT equ 0F6Ch ;# 
# 650 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UCON equ 0F6Dh ;# 
# 701 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UADDR equ 0F6Eh ;# 
# 765 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UCFG equ 0F6Fh ;# 
# 844 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP0 equ 0F70h ;# 
# 952 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP1 equ 0F71h ;# 
# 1060 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP2 equ 0F72h ;# 
# 1168 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP3 equ 0F73h ;# 
# 1276 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP4 equ 0F74h ;# 
# 1384 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP5 equ 0F75h ;# 
# 1492 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP6 equ 0F76h ;# 
# 1600 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP7 equ 0F77h ;# 
# 1708 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP8 equ 0F78h ;# 
# 1784 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP9 equ 0F79h ;# 
# 1860 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP10 equ 0F7Ah ;# 
# 1936 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP11 equ 0F7Bh ;# 
# 2012 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP12 equ 0F7Ch ;# 
# 2088 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP13 equ 0F7Dh ;# 
# 2164 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP14 equ 0F7Eh ;# 
# 2240 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP15 equ 0F7Fh ;# 
# 2316 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTA equ 0F80h ;# 
# 2455 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTB equ 0F81h ;# 
# 2565 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTC equ 0F82h ;# 
# 2707 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTD equ 0F83h ;# 
# 2828 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTE equ 0F84h ;# 
# 2975 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATA equ 0F89h ;# 
# 3075 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATB equ 0F8Ah ;# 
# 3187 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATC equ 0F8Bh ;# 
# 3265 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATD equ 0F8Ch ;# 
# 3377 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATE equ 0F8Dh ;# 
# 3429 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISA equ 0F92h ;# 
# 3434 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRA equ 0F92h ;# 
# 3627 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISB equ 0F93h ;# 
# 3632 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRB equ 0F93h ;# 
# 3849 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISC equ 0F94h ;# 
# 3854 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRC equ 0F94h ;# 
# 4003 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISD equ 0F95h ;# 
# 4008 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRD equ 0F95h ;# 
# 4225 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISE equ 0F96h ;# 
# 4230 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRE equ 0F96h ;# 
# 4327 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
OSCTUNE equ 0F9Bh ;# 
# 4386 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIE1 equ 0F9Dh ;# 
# 4470 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIR1 equ 0F9Eh ;# 
# 4554 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
IPR1 equ 0F9Fh ;# 
# 4638 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIE2 equ 0FA0h ;# 
# 4709 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIR2 equ 0FA1h ;# 
# 4780 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
IPR2 equ 0FA2h ;# 
# 4851 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EECON1 equ 0FA6h ;# 
# 4917 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EECON2 equ 0FA7h ;# 
# 4924 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EEDATA equ 0FA8h ;# 
# 4931 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EEADR equ 0FA9h ;# 
# 4938 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCSTA equ 0FABh ;# 
# 4943 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCSTA1 equ 0FABh ;# 
# 5148 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXSTA equ 0FACh ;# 
# 5153 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXSTA1 equ 0FACh ;# 
# 5404 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXREG equ 0FADh ;# 
# 5409 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXREG1 equ 0FADh ;# 
# 5416 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCREG equ 0FAEh ;# 
# 5421 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCREG1 equ 0FAEh ;# 
# 5428 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRG equ 0FAFh ;# 
# 5433 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRG1 equ 0FAFh ;# 
# 5440 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRGH equ 0FB0h ;# 
# 5447 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T3CON equ 0FB1h ;# 
# 5568 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3 equ 0FB2h ;# 
# 5575 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3L equ 0FB2h ;# 
# 5582 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3H equ 0FB3h ;# 
# 5589 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CMCON equ 0FB4h ;# 
# 5679 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CVRCON equ 0FB5h ;# 
# 5764 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1AS equ 0FB6h ;# 
# 5769 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1AS equ 0FB6h ;# 
# 5926 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1DEL equ 0FB7h ;# 
# 5931 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1DEL equ 0FB7h ;# 
# 6064 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BAUDCON equ 0FB8h ;# 
# 6069 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BAUDCTL equ 0FB8h ;# 
# 6244 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP2CON equ 0FBAh ;# 
# 6308 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2 equ 0FBBh ;# 
# 6315 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2L equ 0FBBh ;# 
# 6322 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2H equ 0FBCh ;# 
# 6329 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1CON equ 0FBDh ;# 
# 6334 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1CON equ 0FBDh ;# 
# 6491 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1 equ 0FBEh ;# 
# 6498 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1L equ 0FBEh ;# 
# 6505 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1H equ 0FBFh ;# 
# 6512 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON2 equ 0FC0h ;# 
# 6583 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON1 equ 0FC1h ;# 
# 6668 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON0 equ 0FC2h ;# 
# 6787 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRES equ 0FC3h ;# 
# 6794 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRESL equ 0FC3h ;# 
# 6801 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRESH equ 0FC4h ;# 
# 6808 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPCON2 equ 0FC5h ;# 
# 6870 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPCON1 equ 0FC6h ;# 
# 6940 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPSTAT equ 0FC7h ;# 
# 7188 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPADD equ 0FC8h ;# 
# 7195 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPBUF equ 0FC9h ;# 
# 7202 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T2CON equ 0FCAh ;# 
# 7300 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PR2 equ 0FCBh ;# 
# 7305 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
MEMCON equ 0FCBh ;# 
# 7410 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR2 equ 0FCCh ;# 
# 7417 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T1CON equ 0FCDh ;# 
# 7520 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1 equ 0FCEh ;# 
# 7527 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1L equ 0FCEh ;# 
# 7534 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1H equ 0FCFh ;# 
# 7541 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCON equ 0FD0h ;# 
# 7690 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
WDTCON equ 0FD1h ;# 
# 7718 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
HLVDCON equ 0FD2h ;# 
# 7723 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LVDCON equ 0FD2h ;# 
# 7988 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
OSCCON equ 0FD3h ;# 
# 8071 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T0CON equ 0FD5h ;# 
# 8141 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0 equ 0FD6h ;# 
# 8148 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0L equ 0FD6h ;# 
# 8155 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0H equ 0FD7h ;# 
# 8162 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
STATUS equ 0FD8h ;# 
# 8233 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2 equ 0FD9h ;# 
# 8240 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2L equ 0FD9h ;# 
# 8247 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2H equ 0FDAh ;# 
# 8254 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW2 equ 0FDBh ;# 
# 8261 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC2 equ 0FDCh ;# 
# 8268 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC2 equ 0FDDh ;# 
# 8275 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC2 equ 0FDEh ;# 
# 8282 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF2 equ 0FDFh ;# 
# 8289 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BSR equ 0FE0h ;# 
# 8296 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1 equ 0FE1h ;# 
# 8303 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1L equ 0FE1h ;# 
# 8310 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1H equ 0FE2h ;# 
# 8317 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW1 equ 0FE3h ;# 
# 8324 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC1 equ 0FE4h ;# 
# 8331 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC1 equ 0FE5h ;# 
# 8338 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC1 equ 0FE6h ;# 
# 8345 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF1 equ 0FE7h ;# 
# 8352 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
WREG equ 0FE8h ;# 
# 8359 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0 equ 0FE9h ;# 
# 8366 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0L equ 0FE9h ;# 
# 8373 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0H equ 0FEAh ;# 
# 8380 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW0 equ 0FEBh ;# 
# 8387 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC0 equ 0FECh ;# 
# 8394 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC0 equ 0FEDh ;# 
# 8401 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC0 equ 0FEEh ;# 
# 8408 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF0 equ 0FEFh ;# 
# 8415 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON3 equ 0FF0h ;# 
# 8507 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON2 equ 0FF1h ;# 
# 8584 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON equ 0FF2h ;# 
# 8701 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PROD equ 0FF3h ;# 
# 8708 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PRODL equ 0FF3h ;# 
# 8715 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PRODH equ 0FF4h ;# 
# 8722 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TABLAT equ 0FF5h ;# 
# 8731 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTR equ 0FF6h ;# 
# 8738 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRL equ 0FF6h ;# 
# 8745 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRH equ 0FF7h ;# 
# 8752 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRU equ 0FF8h ;# 
# 8761 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLAT equ 0FF9h ;# 
# 8768 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PC equ 0FF9h ;# 
# 8775 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCL equ 0FF9h ;# 
# 8782 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLATH equ 0FFAh ;# 
# 8789 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLATU equ 0FFBh ;# 
# 8796 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
STKPTR equ 0FFCh ;# 
# 8872 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOS equ 0FFDh ;# 
# 8879 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSL equ 0FFDh ;# 
# 8886 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSH equ 0FFEh ;# 
# 8893 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSU equ 0FFFh ;# 
# 54 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPDATA equ 0F62h ;# 
# 74 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPCFG equ 0F63h ;# 
# 151 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPEPS equ 0F64h ;# 
# 225 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPCON equ 0F65h ;# 
# 251 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRM equ 0F66h ;# 
# 258 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRML equ 0F66h ;# 
# 336 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRMH equ 0F67h ;# 
# 376 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UIR equ 0F68h ;# 
# 432 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UIE equ 0F69h ;# 
# 488 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEIR equ 0F6Ah ;# 
# 539 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEIE equ 0F6Bh ;# 
# 590 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
USTAT equ 0F6Ch ;# 
# 650 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UCON equ 0F6Dh ;# 
# 701 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UADDR equ 0F6Eh ;# 
# 765 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UCFG equ 0F6Fh ;# 
# 844 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP0 equ 0F70h ;# 
# 952 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP1 equ 0F71h ;# 
# 1060 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP2 equ 0F72h ;# 
# 1168 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP3 equ 0F73h ;# 
# 1276 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP4 equ 0F74h ;# 
# 1384 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP5 equ 0F75h ;# 
# 1492 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP6 equ 0F76h ;# 
# 1600 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP7 equ 0F77h ;# 
# 1708 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP8 equ 0F78h ;# 
# 1784 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP9 equ 0F79h ;# 
# 1860 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP10 equ 0F7Ah ;# 
# 1936 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP11 equ 0F7Bh ;# 
# 2012 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP12 equ 0F7Ch ;# 
# 2088 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP13 equ 0F7Dh ;# 
# 2164 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP14 equ 0F7Eh ;# 
# 2240 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP15 equ 0F7Fh ;# 
# 2316 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTA equ 0F80h ;# 
# 2455 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTB equ 0F81h ;# 
# 2565 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTC equ 0F82h ;# 
# 2707 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTD equ 0F83h ;# 
# 2828 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTE equ 0F84h ;# 
# 2975 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATA equ 0F89h ;# 
# 3075 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATB equ 0F8Ah ;# 
# 3187 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATC equ 0F8Bh ;# 
# 3265 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATD equ 0F8Ch ;# 
# 3377 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATE equ 0F8Dh ;# 
# 3429 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISA equ 0F92h ;# 
# 3434 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRA equ 0F92h ;# 
# 3627 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISB equ 0F93h ;# 
# 3632 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRB equ 0F93h ;# 
# 3849 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISC equ 0F94h ;# 
# 3854 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRC equ 0F94h ;# 
# 4003 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISD equ 0F95h ;# 
# 4008 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRD equ 0F95h ;# 
# 4225 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISE equ 0F96h ;# 
# 4230 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRE equ 0F96h ;# 
# 4327 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
OSCTUNE equ 0F9Bh ;# 
# 4386 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIE1 equ 0F9Dh ;# 
# 4470 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIR1 equ 0F9Eh ;# 
# 4554 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
IPR1 equ 0F9Fh ;# 
# 4638 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIE2 equ 0FA0h ;# 
# 4709 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIR2 equ 0FA1h ;# 
# 4780 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
IPR2 equ 0FA2h ;# 
# 4851 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EECON1 equ 0FA6h ;# 
# 4917 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EECON2 equ 0FA7h ;# 
# 4924 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EEDATA equ 0FA8h ;# 
# 4931 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EEADR equ 0FA9h ;# 
# 4938 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCSTA equ 0FABh ;# 
# 4943 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCSTA1 equ 0FABh ;# 
# 5148 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXSTA equ 0FACh ;# 
# 5153 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXSTA1 equ 0FACh ;# 
# 5404 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXREG equ 0FADh ;# 
# 5409 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXREG1 equ 0FADh ;# 
# 5416 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCREG equ 0FAEh ;# 
# 5421 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCREG1 equ 0FAEh ;# 
# 5428 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRG equ 0FAFh ;# 
# 5433 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRG1 equ 0FAFh ;# 
# 5440 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRGH equ 0FB0h ;# 
# 5447 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T3CON equ 0FB1h ;# 
# 5568 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3 equ 0FB2h ;# 
# 5575 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3L equ 0FB2h ;# 
# 5582 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3H equ 0FB3h ;# 
# 5589 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CMCON equ 0FB4h ;# 
# 5679 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CVRCON equ 0FB5h ;# 
# 5764 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1AS equ 0FB6h ;# 
# 5769 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1AS equ 0FB6h ;# 
# 5926 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1DEL equ 0FB7h ;# 
# 5931 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1DEL equ 0FB7h ;# 
# 6064 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BAUDCON equ 0FB8h ;# 
# 6069 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BAUDCTL equ 0FB8h ;# 
# 6244 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP2CON equ 0FBAh ;# 
# 6308 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2 equ 0FBBh ;# 
# 6315 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2L equ 0FBBh ;# 
# 6322 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2H equ 0FBCh ;# 
# 6329 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1CON equ 0FBDh ;# 
# 6334 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1CON equ 0FBDh ;# 
# 6491 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1 equ 0FBEh ;# 
# 6498 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1L equ 0FBEh ;# 
# 6505 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1H equ 0FBFh ;# 
# 6512 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON2 equ 0FC0h ;# 
# 6583 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON1 equ 0FC1h ;# 
# 6668 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON0 equ 0FC2h ;# 
# 6787 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRES equ 0FC3h ;# 
# 6794 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRESL equ 0FC3h ;# 
# 6801 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRESH equ 0FC4h ;# 
# 6808 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPCON2 equ 0FC5h ;# 
# 6870 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPCON1 equ 0FC6h ;# 
# 6940 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPSTAT equ 0FC7h ;# 
# 7188 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPADD equ 0FC8h ;# 
# 7195 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPBUF equ 0FC9h ;# 
# 7202 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T2CON equ 0FCAh ;# 
# 7300 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PR2 equ 0FCBh ;# 
# 7305 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
MEMCON equ 0FCBh ;# 
# 7410 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR2 equ 0FCCh ;# 
# 7417 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T1CON equ 0FCDh ;# 
# 7520 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1 equ 0FCEh ;# 
# 7527 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1L equ 0FCEh ;# 
# 7534 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1H equ 0FCFh ;# 
# 7541 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCON equ 0FD0h ;# 
# 7690 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
WDTCON equ 0FD1h ;# 
# 7718 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
HLVDCON equ 0FD2h ;# 
# 7723 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LVDCON equ 0FD2h ;# 
# 7988 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
OSCCON equ 0FD3h ;# 
# 8071 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T0CON equ 0FD5h ;# 
# 8141 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0 equ 0FD6h ;# 
# 8148 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0L equ 0FD6h ;# 
# 8155 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0H equ 0FD7h ;# 
# 8162 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
STATUS equ 0FD8h ;# 
# 8233 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2 equ 0FD9h ;# 
# 8240 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2L equ 0FD9h ;# 
# 8247 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2H equ 0FDAh ;# 
# 8254 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW2 equ 0FDBh ;# 
# 8261 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC2 equ 0FDCh ;# 
# 8268 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC2 equ 0FDDh ;# 
# 8275 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC2 equ 0FDEh ;# 
# 8282 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF2 equ 0FDFh ;# 
# 8289 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BSR equ 0FE0h ;# 
# 8296 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1 equ 0FE1h ;# 
# 8303 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1L equ 0FE1h ;# 
# 8310 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1H equ 0FE2h ;# 
# 8317 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW1 equ 0FE3h ;# 
# 8324 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC1 equ 0FE4h ;# 
# 8331 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC1 equ 0FE5h ;# 
# 8338 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC1 equ 0FE6h ;# 
# 8345 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF1 equ 0FE7h ;# 
# 8352 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
WREG equ 0FE8h ;# 
# 8359 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0 equ 0FE9h ;# 
# 8366 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0L equ 0FE9h ;# 
# 8373 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0H equ 0FEAh ;# 
# 8380 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW0 equ 0FEBh ;# 
# 8387 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC0 equ 0FECh ;# 
# 8394 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC0 equ 0FEDh ;# 
# 8401 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC0 equ 0FEEh ;# 
# 8408 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF0 equ 0FEFh ;# 
# 8415 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON3 equ 0FF0h ;# 
# 8507 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON2 equ 0FF1h ;# 
# 8584 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON equ 0FF2h ;# 
# 8701 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PROD equ 0FF3h ;# 
# 8708 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PRODL equ 0FF3h ;# 
# 8715 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PRODH equ 0FF4h ;# 
# 8722 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TABLAT equ 0FF5h ;# 
# 8731 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTR equ 0FF6h ;# 
# 8738 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRL equ 0FF6h ;# 
# 8745 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRH equ 0FF7h ;# 
# 8752 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRU equ 0FF8h ;# 
# 8761 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLAT equ 0FF9h ;# 
# 8768 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PC equ 0FF9h ;# 
# 8775 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCL equ 0FF9h ;# 
# 8782 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLATH equ 0FFAh ;# 
# 8789 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLATU equ 0FFBh ;# 
# 8796 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
STKPTR equ 0FFCh ;# 
# 8872 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOS equ 0FFDh ;# 
# 8879 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSL equ 0FFDh ;# 
# 8886 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSH equ 0FFEh ;# 
# 8893 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSU equ 0FFFh ;# 
# 54 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPDATA equ 0F62h ;# 
# 74 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPCFG equ 0F63h ;# 
# 151 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPEPS equ 0F64h ;# 
# 225 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPCON equ 0F65h ;# 
# 251 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRM equ 0F66h ;# 
# 258 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRML equ 0F66h ;# 
# 336 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRMH equ 0F67h ;# 
# 376 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UIR equ 0F68h ;# 
# 432 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UIE equ 0F69h ;# 
# 488 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEIR equ 0F6Ah ;# 
# 539 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEIE equ 0F6Bh ;# 
# 590 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
USTAT equ 0F6Ch ;# 
# 650 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UCON equ 0F6Dh ;# 
# 701 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UADDR equ 0F6Eh ;# 
# 765 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UCFG equ 0F6Fh ;# 
# 844 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP0 equ 0F70h ;# 
# 952 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP1 equ 0F71h ;# 
# 1060 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP2 equ 0F72h ;# 
# 1168 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP3 equ 0F73h ;# 
# 1276 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP4 equ 0F74h ;# 
# 1384 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP5 equ 0F75h ;# 
# 1492 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP6 equ 0F76h ;# 
# 1600 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP7 equ 0F77h ;# 
# 1708 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP8 equ 0F78h ;# 
# 1784 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP9 equ 0F79h ;# 
# 1860 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP10 equ 0F7Ah ;# 
# 1936 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP11 equ 0F7Bh ;# 
# 2012 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP12 equ 0F7Ch ;# 
# 2088 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP13 equ 0F7Dh ;# 
# 2164 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP14 equ 0F7Eh ;# 
# 2240 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP15 equ 0F7Fh ;# 
# 2316 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTA equ 0F80h ;# 
# 2455 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTB equ 0F81h ;# 
# 2565 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTC equ 0F82h ;# 
# 2707 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTD equ 0F83h ;# 
# 2828 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTE equ 0F84h ;# 
# 2975 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATA equ 0F89h ;# 
# 3075 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATB equ 0F8Ah ;# 
# 3187 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATC equ 0F8Bh ;# 
# 3265 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATD equ 0F8Ch ;# 
# 3377 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATE equ 0F8Dh ;# 
# 3429 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISA equ 0F92h ;# 
# 3434 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRA equ 0F92h ;# 
# 3627 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISB equ 0F93h ;# 
# 3632 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRB equ 0F93h ;# 
# 3849 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISC equ 0F94h ;# 
# 3854 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRC equ 0F94h ;# 
# 4003 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISD equ 0F95h ;# 
# 4008 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRD equ 0F95h ;# 
# 4225 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISE equ 0F96h ;# 
# 4230 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRE equ 0F96h ;# 
# 4327 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
OSCTUNE equ 0F9Bh ;# 
# 4386 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIE1 equ 0F9Dh ;# 
# 4470 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIR1 equ 0F9Eh ;# 
# 4554 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
IPR1 equ 0F9Fh ;# 
# 4638 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIE2 equ 0FA0h ;# 
# 4709 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIR2 equ 0FA1h ;# 
# 4780 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
IPR2 equ 0FA2h ;# 
# 4851 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EECON1 equ 0FA6h ;# 
# 4917 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EECON2 equ 0FA7h ;# 
# 4924 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EEDATA equ 0FA8h ;# 
# 4931 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EEADR equ 0FA9h ;# 
# 4938 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCSTA equ 0FABh ;# 
# 4943 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCSTA1 equ 0FABh ;# 
# 5148 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXSTA equ 0FACh ;# 
# 5153 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXSTA1 equ 0FACh ;# 
# 5404 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXREG equ 0FADh ;# 
# 5409 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXREG1 equ 0FADh ;# 
# 5416 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCREG equ 0FAEh ;# 
# 5421 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCREG1 equ 0FAEh ;# 
# 5428 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRG equ 0FAFh ;# 
# 5433 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRG1 equ 0FAFh ;# 
# 5440 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRGH equ 0FB0h ;# 
# 5447 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T3CON equ 0FB1h ;# 
# 5568 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3 equ 0FB2h ;# 
# 5575 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3L equ 0FB2h ;# 
# 5582 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3H equ 0FB3h ;# 
# 5589 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CMCON equ 0FB4h ;# 
# 5679 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CVRCON equ 0FB5h ;# 
# 5764 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1AS equ 0FB6h ;# 
# 5769 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1AS equ 0FB6h ;# 
# 5926 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1DEL equ 0FB7h ;# 
# 5931 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1DEL equ 0FB7h ;# 
# 6064 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BAUDCON equ 0FB8h ;# 
# 6069 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BAUDCTL equ 0FB8h ;# 
# 6244 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP2CON equ 0FBAh ;# 
# 6308 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2 equ 0FBBh ;# 
# 6315 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2L equ 0FBBh ;# 
# 6322 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2H equ 0FBCh ;# 
# 6329 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1CON equ 0FBDh ;# 
# 6334 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1CON equ 0FBDh ;# 
# 6491 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1 equ 0FBEh ;# 
# 6498 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1L equ 0FBEh ;# 
# 6505 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1H equ 0FBFh ;# 
# 6512 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON2 equ 0FC0h ;# 
# 6583 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON1 equ 0FC1h ;# 
# 6668 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON0 equ 0FC2h ;# 
# 6787 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRES equ 0FC3h ;# 
# 6794 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRESL equ 0FC3h ;# 
# 6801 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRESH equ 0FC4h ;# 
# 6808 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPCON2 equ 0FC5h ;# 
# 6870 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPCON1 equ 0FC6h ;# 
# 6940 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPSTAT equ 0FC7h ;# 
# 7188 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPADD equ 0FC8h ;# 
# 7195 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPBUF equ 0FC9h ;# 
# 7202 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T2CON equ 0FCAh ;# 
# 7300 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PR2 equ 0FCBh ;# 
# 7305 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
MEMCON equ 0FCBh ;# 
# 7410 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR2 equ 0FCCh ;# 
# 7417 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T1CON equ 0FCDh ;# 
# 7520 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1 equ 0FCEh ;# 
# 7527 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1L equ 0FCEh ;# 
# 7534 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1H equ 0FCFh ;# 
# 7541 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCON equ 0FD0h ;# 
# 7690 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
WDTCON equ 0FD1h ;# 
# 7718 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
HLVDCON equ 0FD2h ;# 
# 7723 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LVDCON equ 0FD2h ;# 
# 7988 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
OSCCON equ 0FD3h ;# 
# 8071 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T0CON equ 0FD5h ;# 
# 8141 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0 equ 0FD6h ;# 
# 8148 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0L equ 0FD6h ;# 
# 8155 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0H equ 0FD7h ;# 
# 8162 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
STATUS equ 0FD8h ;# 
# 8233 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2 equ 0FD9h ;# 
# 8240 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2L equ 0FD9h ;# 
# 8247 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2H equ 0FDAh ;# 
# 8254 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW2 equ 0FDBh ;# 
# 8261 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC2 equ 0FDCh ;# 
# 8268 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC2 equ 0FDDh ;# 
# 8275 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC2 equ 0FDEh ;# 
# 8282 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF2 equ 0FDFh ;# 
# 8289 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BSR equ 0FE0h ;# 
# 8296 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1 equ 0FE1h ;# 
# 8303 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1L equ 0FE1h ;# 
# 8310 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1H equ 0FE2h ;# 
# 8317 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW1 equ 0FE3h ;# 
# 8324 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC1 equ 0FE4h ;# 
# 8331 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC1 equ 0FE5h ;# 
# 8338 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC1 equ 0FE6h ;# 
# 8345 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF1 equ 0FE7h ;# 
# 8352 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
WREG equ 0FE8h ;# 
# 8359 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0 equ 0FE9h ;# 
# 8366 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0L equ 0FE9h ;# 
# 8373 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0H equ 0FEAh ;# 
# 8380 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW0 equ 0FEBh ;# 
# 8387 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC0 equ 0FECh ;# 
# 8394 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC0 equ 0FEDh ;# 
# 8401 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC0 equ 0FEEh ;# 
# 8408 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF0 equ 0FEFh ;# 
# 8415 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON3 equ 0FF0h ;# 
# 8507 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON2 equ 0FF1h ;# 
# 8584 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON equ 0FF2h ;# 
# 8701 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PROD equ 0FF3h ;# 
# 8708 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PRODL equ 0FF3h ;# 
# 8715 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PRODH equ 0FF4h ;# 
# 8722 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TABLAT equ 0FF5h ;# 
# 8731 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTR equ 0FF6h ;# 
# 8738 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRL equ 0FF6h ;# 
# 8745 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRH equ 0FF7h ;# 
# 8752 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRU equ 0FF8h ;# 
# 8761 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLAT equ 0FF9h ;# 
# 8768 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PC equ 0FF9h ;# 
# 8775 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCL equ 0FF9h ;# 
# 8782 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLATH equ 0FFAh ;# 
# 8789 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLATU equ 0FFBh ;# 
# 8796 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
STKPTR equ 0FFCh ;# 
# 8872 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOS equ 0FFDh ;# 
# 8879 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSL equ 0FFDh ;# 
# 8886 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSH equ 0FFEh ;# 
# 8893 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSU equ 0FFFh ;# 
# 54 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPDATA equ 0F62h ;# 
# 74 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPCFG equ 0F63h ;# 
# 151 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPEPS equ 0F64h ;# 
# 225 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPCON equ 0F65h ;# 
# 251 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRM equ 0F66h ;# 
# 258 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRML equ 0F66h ;# 
# 336 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRMH equ 0F67h ;# 
# 376 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UIR equ 0F68h ;# 
# 432 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UIE equ 0F69h ;# 
# 488 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEIR equ 0F6Ah ;# 
# 539 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEIE equ 0F6Bh ;# 
# 590 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
USTAT equ 0F6Ch ;# 
# 650 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UCON equ 0F6Dh ;# 
# 701 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UADDR equ 0F6Eh ;# 
# 765 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UCFG equ 0F6Fh ;# 
# 844 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP0 equ 0F70h ;# 
# 952 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP1 equ 0F71h ;# 
# 1060 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP2 equ 0F72h ;# 
# 1168 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP3 equ 0F73h ;# 
# 1276 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP4 equ 0F74h ;# 
# 1384 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP5 equ 0F75h ;# 
# 1492 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP6 equ 0F76h ;# 
# 1600 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP7 equ 0F77h ;# 
# 1708 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP8 equ 0F78h ;# 
# 1784 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP9 equ 0F79h ;# 
# 1860 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP10 equ 0F7Ah ;# 
# 1936 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP11 equ 0F7Bh ;# 
# 2012 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP12 equ 0F7Ch ;# 
# 2088 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP13 equ 0F7Dh ;# 
# 2164 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP14 equ 0F7Eh ;# 
# 2240 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP15 equ 0F7Fh ;# 
# 2316 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTA equ 0F80h ;# 
# 2455 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTB equ 0F81h ;# 
# 2565 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTC equ 0F82h ;# 
# 2707 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTD equ 0F83h ;# 
# 2828 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTE equ 0F84h ;# 
# 2975 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATA equ 0F89h ;# 
# 3075 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATB equ 0F8Ah ;# 
# 3187 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATC equ 0F8Bh ;# 
# 3265 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATD equ 0F8Ch ;# 
# 3377 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATE equ 0F8Dh ;# 
# 3429 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISA equ 0F92h ;# 
# 3434 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRA equ 0F92h ;# 
# 3627 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISB equ 0F93h ;# 
# 3632 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRB equ 0F93h ;# 
# 3849 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISC equ 0F94h ;# 
# 3854 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRC equ 0F94h ;# 
# 4003 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISD equ 0F95h ;# 
# 4008 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRD equ 0F95h ;# 
# 4225 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISE equ 0F96h ;# 
# 4230 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRE equ 0F96h ;# 
# 4327 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
OSCTUNE equ 0F9Bh ;# 
# 4386 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIE1 equ 0F9Dh ;# 
# 4470 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIR1 equ 0F9Eh ;# 
# 4554 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
IPR1 equ 0F9Fh ;# 
# 4638 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIE2 equ 0FA0h ;# 
# 4709 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIR2 equ 0FA1h ;# 
# 4780 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
IPR2 equ 0FA2h ;# 
# 4851 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EECON1 equ 0FA6h ;# 
# 4917 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EECON2 equ 0FA7h ;# 
# 4924 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EEDATA equ 0FA8h ;# 
# 4931 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EEADR equ 0FA9h ;# 
# 4938 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCSTA equ 0FABh ;# 
# 4943 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCSTA1 equ 0FABh ;# 
# 5148 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXSTA equ 0FACh ;# 
# 5153 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXSTA1 equ 0FACh ;# 
# 5404 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXREG equ 0FADh ;# 
# 5409 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXREG1 equ 0FADh ;# 
# 5416 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCREG equ 0FAEh ;# 
# 5421 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCREG1 equ 0FAEh ;# 
# 5428 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRG equ 0FAFh ;# 
# 5433 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRG1 equ 0FAFh ;# 
# 5440 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRGH equ 0FB0h ;# 
# 5447 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T3CON equ 0FB1h ;# 
# 5568 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3 equ 0FB2h ;# 
# 5575 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3L equ 0FB2h ;# 
# 5582 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3H equ 0FB3h ;# 
# 5589 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CMCON equ 0FB4h ;# 
# 5679 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CVRCON equ 0FB5h ;# 
# 5764 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1AS equ 0FB6h ;# 
# 5769 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1AS equ 0FB6h ;# 
# 5926 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1DEL equ 0FB7h ;# 
# 5931 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1DEL equ 0FB7h ;# 
# 6064 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BAUDCON equ 0FB8h ;# 
# 6069 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BAUDCTL equ 0FB8h ;# 
# 6244 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP2CON equ 0FBAh ;# 
# 6308 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2 equ 0FBBh ;# 
# 6315 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2L equ 0FBBh ;# 
# 6322 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2H equ 0FBCh ;# 
# 6329 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1CON equ 0FBDh ;# 
# 6334 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1CON equ 0FBDh ;# 
# 6491 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1 equ 0FBEh ;# 
# 6498 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1L equ 0FBEh ;# 
# 6505 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1H equ 0FBFh ;# 
# 6512 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON2 equ 0FC0h ;# 
# 6583 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON1 equ 0FC1h ;# 
# 6668 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON0 equ 0FC2h ;# 
# 6787 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRES equ 0FC3h ;# 
# 6794 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRESL equ 0FC3h ;# 
# 6801 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRESH equ 0FC4h ;# 
# 6808 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPCON2 equ 0FC5h ;# 
# 6870 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPCON1 equ 0FC6h ;# 
# 6940 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPSTAT equ 0FC7h ;# 
# 7188 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPADD equ 0FC8h ;# 
# 7195 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPBUF equ 0FC9h ;# 
# 7202 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T2CON equ 0FCAh ;# 
# 7300 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PR2 equ 0FCBh ;# 
# 7305 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
MEMCON equ 0FCBh ;# 
# 7410 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR2 equ 0FCCh ;# 
# 7417 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T1CON equ 0FCDh ;# 
# 7520 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1 equ 0FCEh ;# 
# 7527 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1L equ 0FCEh ;# 
# 7534 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1H equ 0FCFh ;# 
# 7541 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCON equ 0FD0h ;# 
# 7690 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
WDTCON equ 0FD1h ;# 
# 7718 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
HLVDCON equ 0FD2h ;# 
# 7723 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LVDCON equ 0FD2h ;# 
# 7988 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
OSCCON equ 0FD3h ;# 
# 8071 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T0CON equ 0FD5h ;# 
# 8141 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0 equ 0FD6h ;# 
# 8148 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0L equ 0FD6h ;# 
# 8155 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0H equ 0FD7h ;# 
# 8162 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
STATUS equ 0FD8h ;# 
# 8233 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2 equ 0FD9h ;# 
# 8240 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2L equ 0FD9h ;# 
# 8247 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2H equ 0FDAh ;# 
# 8254 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW2 equ 0FDBh ;# 
# 8261 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC2 equ 0FDCh ;# 
# 8268 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC2 equ 0FDDh ;# 
# 8275 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC2 equ 0FDEh ;# 
# 8282 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF2 equ 0FDFh ;# 
# 8289 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BSR equ 0FE0h ;# 
# 8296 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1 equ 0FE1h ;# 
# 8303 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1L equ 0FE1h ;# 
# 8310 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1H equ 0FE2h ;# 
# 8317 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW1 equ 0FE3h ;# 
# 8324 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC1 equ 0FE4h ;# 
# 8331 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC1 equ 0FE5h ;# 
# 8338 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC1 equ 0FE6h ;# 
# 8345 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF1 equ 0FE7h ;# 
# 8352 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
WREG equ 0FE8h ;# 
# 8359 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0 equ 0FE9h ;# 
# 8366 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0L equ 0FE9h ;# 
# 8373 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0H equ 0FEAh ;# 
# 8380 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW0 equ 0FEBh ;# 
# 8387 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC0 equ 0FECh ;# 
# 8394 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC0 equ 0FEDh ;# 
# 8401 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC0 equ 0FEEh ;# 
# 8408 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF0 equ 0FEFh ;# 
# 8415 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON3 equ 0FF0h ;# 
# 8507 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON2 equ 0FF1h ;# 
# 8584 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON equ 0FF2h ;# 
# 8701 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PROD equ 0FF3h ;# 
# 8708 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PRODL equ 0FF3h ;# 
# 8715 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PRODH equ 0FF4h ;# 
# 8722 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TABLAT equ 0FF5h ;# 
# 8731 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTR equ 0FF6h ;# 
# 8738 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRL equ 0FF6h ;# 
# 8745 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRH equ 0FF7h ;# 
# 8752 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRU equ 0FF8h ;# 
# 8761 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLAT equ 0FF9h ;# 
# 8768 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PC equ 0FF9h ;# 
# 8775 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCL equ 0FF9h ;# 
# 8782 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLATH equ 0FFAh ;# 
# 8789 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLATU equ 0FFBh ;# 
# 8796 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
STKPTR equ 0FFCh ;# 
# 8872 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOS equ 0FFDh ;# 
# 8879 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSL equ 0FFDh ;# 
# 8886 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSH equ 0FFEh ;# 
# 8893 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSU equ 0FFFh ;# 
# 54 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPDATA equ 0F62h ;# 
# 74 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPCFG equ 0F63h ;# 
# 151 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPEPS equ 0F64h ;# 
# 225 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPPCON equ 0F65h ;# 
# 251 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRM equ 0F66h ;# 
# 258 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRML equ 0F66h ;# 
# 336 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UFRMH equ 0F67h ;# 
# 376 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UIR equ 0F68h ;# 
# 432 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UIE equ 0F69h ;# 
# 488 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEIR equ 0F6Ah ;# 
# 539 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEIE equ 0F6Bh ;# 
# 590 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
USTAT equ 0F6Ch ;# 
# 650 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UCON equ 0F6Dh ;# 
# 701 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UADDR equ 0F6Eh ;# 
# 765 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UCFG equ 0F6Fh ;# 
# 844 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP0 equ 0F70h ;# 
# 952 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP1 equ 0F71h ;# 
# 1060 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP2 equ 0F72h ;# 
# 1168 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP3 equ 0F73h ;# 
# 1276 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP4 equ 0F74h ;# 
# 1384 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP5 equ 0F75h ;# 
# 1492 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP6 equ 0F76h ;# 
# 1600 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP7 equ 0F77h ;# 
# 1708 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP8 equ 0F78h ;# 
# 1784 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP9 equ 0F79h ;# 
# 1860 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP10 equ 0F7Ah ;# 
# 1936 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP11 equ 0F7Bh ;# 
# 2012 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP12 equ 0F7Ch ;# 
# 2088 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP13 equ 0F7Dh ;# 
# 2164 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP14 equ 0F7Eh ;# 
# 2240 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
UEP15 equ 0F7Fh ;# 
# 2316 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTA equ 0F80h ;# 
# 2455 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTB equ 0F81h ;# 
# 2565 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTC equ 0F82h ;# 
# 2707 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTD equ 0F83h ;# 
# 2828 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PORTE equ 0F84h ;# 
# 2975 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATA equ 0F89h ;# 
# 3075 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATB equ 0F8Ah ;# 
# 3187 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATC equ 0F8Bh ;# 
# 3265 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATD equ 0F8Ch ;# 
# 3377 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LATE equ 0F8Dh ;# 
# 3429 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISA equ 0F92h ;# 
# 3434 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRA equ 0F92h ;# 
# 3627 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISB equ 0F93h ;# 
# 3632 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRB equ 0F93h ;# 
# 3849 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISC equ 0F94h ;# 
# 3854 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRC equ 0F94h ;# 
# 4003 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISD equ 0F95h ;# 
# 4008 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRD equ 0F95h ;# 
# 4225 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TRISE equ 0F96h ;# 
# 4230 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
DDRE equ 0F96h ;# 
# 4327 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
OSCTUNE equ 0F9Bh ;# 
# 4386 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIE1 equ 0F9Dh ;# 
# 4470 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIR1 equ 0F9Eh ;# 
# 4554 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
IPR1 equ 0F9Fh ;# 
# 4638 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIE2 equ 0FA0h ;# 
# 4709 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PIR2 equ 0FA1h ;# 
# 4780 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
IPR2 equ 0FA2h ;# 
# 4851 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EECON1 equ 0FA6h ;# 
# 4917 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EECON2 equ 0FA7h ;# 
# 4924 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EEDATA equ 0FA8h ;# 
# 4931 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
EEADR equ 0FA9h ;# 
# 4938 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCSTA equ 0FABh ;# 
# 4943 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCSTA1 equ 0FABh ;# 
# 5148 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXSTA equ 0FACh ;# 
# 5153 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXSTA1 equ 0FACh ;# 
# 5404 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXREG equ 0FADh ;# 
# 5409 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TXREG1 equ 0FADh ;# 
# 5416 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCREG equ 0FAEh ;# 
# 5421 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCREG1 equ 0FAEh ;# 
# 5428 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRG equ 0FAFh ;# 
# 5433 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRG1 equ 0FAFh ;# 
# 5440 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SPBRGH equ 0FB0h ;# 
# 5447 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T3CON equ 0FB1h ;# 
# 5568 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3 equ 0FB2h ;# 
# 5575 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3L equ 0FB2h ;# 
# 5582 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR3H equ 0FB3h ;# 
# 5589 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CMCON equ 0FB4h ;# 
# 5679 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CVRCON equ 0FB5h ;# 
# 5764 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1AS equ 0FB6h ;# 
# 5769 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1AS equ 0FB6h ;# 
# 5926 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1DEL equ 0FB7h ;# 
# 5931 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1DEL equ 0FB7h ;# 
# 6064 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BAUDCON equ 0FB8h ;# 
# 6069 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BAUDCTL equ 0FB8h ;# 
# 6244 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP2CON equ 0FBAh ;# 
# 6308 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2 equ 0FBBh ;# 
# 6315 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2L equ 0FBBh ;# 
# 6322 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR2H equ 0FBCh ;# 
# 6329 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCP1CON equ 0FBDh ;# 
# 6334 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ECCP1CON equ 0FBDh ;# 
# 6491 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1 equ 0FBEh ;# 
# 6498 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1L equ 0FBEh ;# 
# 6505 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
CCPR1H equ 0FBFh ;# 
# 6512 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON2 equ 0FC0h ;# 
# 6583 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON1 equ 0FC1h ;# 
# 6668 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADCON0 equ 0FC2h ;# 
# 6787 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRES equ 0FC3h ;# 
# 6794 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRESL equ 0FC3h ;# 
# 6801 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
ADRESH equ 0FC4h ;# 
# 6808 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPCON2 equ 0FC5h ;# 
# 6870 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPCON1 equ 0FC6h ;# 
# 6940 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPSTAT equ 0FC7h ;# 
# 7188 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPADD equ 0FC8h ;# 
# 7195 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
SSPBUF equ 0FC9h ;# 
# 7202 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T2CON equ 0FCAh ;# 
# 7300 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PR2 equ 0FCBh ;# 
# 7305 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
MEMCON equ 0FCBh ;# 
# 7410 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR2 equ 0FCCh ;# 
# 7417 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T1CON equ 0FCDh ;# 
# 7520 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1 equ 0FCEh ;# 
# 7527 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1L equ 0FCEh ;# 
# 7534 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR1H equ 0FCFh ;# 
# 7541 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
RCON equ 0FD0h ;# 
# 7690 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
WDTCON equ 0FD1h ;# 
# 7718 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
HLVDCON equ 0FD2h ;# 
# 7723 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
LVDCON equ 0FD2h ;# 
# 7988 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
OSCCON equ 0FD3h ;# 
# 8071 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
T0CON equ 0FD5h ;# 
# 8141 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0 equ 0FD6h ;# 
# 8148 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0L equ 0FD6h ;# 
# 8155 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TMR0H equ 0FD7h ;# 
# 8162 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
STATUS equ 0FD8h ;# 
# 8233 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2 equ 0FD9h ;# 
# 8240 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2L equ 0FD9h ;# 
# 8247 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR2H equ 0FDAh ;# 
# 8254 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW2 equ 0FDBh ;# 
# 8261 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC2 equ 0FDCh ;# 
# 8268 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC2 equ 0FDDh ;# 
# 8275 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC2 equ 0FDEh ;# 
# 8282 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF2 equ 0FDFh ;# 
# 8289 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
BSR equ 0FE0h ;# 
# 8296 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1 equ 0FE1h ;# 
# 8303 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1L equ 0FE1h ;# 
# 8310 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR1H equ 0FE2h ;# 
# 8317 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW1 equ 0FE3h ;# 
# 8324 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC1 equ 0FE4h ;# 
# 8331 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC1 equ 0FE5h ;# 
# 8338 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC1 equ 0FE6h ;# 
# 8345 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF1 equ 0FE7h ;# 
# 8352 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
WREG equ 0FE8h ;# 
# 8359 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0 equ 0FE9h ;# 
# 8366 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0L equ 0FE9h ;# 
# 8373 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
FSR0H equ 0FEAh ;# 
# 8380 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PLUSW0 equ 0FEBh ;# 
# 8387 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PREINC0 equ 0FECh ;# 
# 8394 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTDEC0 equ 0FEDh ;# 
# 8401 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
POSTINC0 equ 0FEEh ;# 
# 8408 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INDF0 equ 0FEFh ;# 
# 8415 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON3 equ 0FF0h ;# 
# 8507 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON2 equ 0FF1h ;# 
# 8584 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
INTCON equ 0FF2h ;# 
# 8701 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PROD equ 0FF3h ;# 
# 8708 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PRODL equ 0FF3h ;# 
# 8715 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PRODH equ 0FF4h ;# 
# 8722 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TABLAT equ 0FF5h ;# 
# 8731 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTR equ 0FF6h ;# 
# 8738 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRL equ 0FF6h ;# 
# 8745 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRH equ 0FF7h ;# 
# 8752 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TBLPTRU equ 0FF8h ;# 
# 8761 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLAT equ 0FF9h ;# 
# 8768 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PC equ 0FF9h ;# 
# 8775 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCL equ 0FF9h ;# 
# 8782 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLATH equ 0FFAh ;# 
# 8789 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
PCLATU equ 0FFBh ;# 
# 8796 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
STKPTR equ 0FFCh ;# 
# 8872 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOS equ 0FFDh ;# 
# 8879 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSL equ 0FFDh ;# 
# 8886 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSH equ 0FFEh ;# 
# 8893 "D:\Trabajo\Dobladora\pic\dfp\PIC18F4550_mini_DFP\xc8\pic\include\proc/pic18f4550.h"
TOSU equ 0FFFh ;# 
	debug_source C
	FNCALL	_main,_CDCTxService
	FNCALL	_main,_getsUSBUSART
	FNCALL	_main,_handleFrame
	FNCALL	_main,_initUSBLib
	FNCALL	_main,_isUSBReady
	FNCALL	_main,_proto_parse_byte
	FNCALL	_main,_proto_parser_init
	FNCALL	_main,_queueFrame
	FNCALL	_main,_serviceTx
	FNCALL	_main,_timer1Init
	FNCALL	_serviceTx,_putUSBUSART
	FNCALL	_proto_parse_byte,_proto_crc16
	FNCALL	_initUSBLib,_USBDeviceAttach
	FNCALL	_initUSBLib,_USBDeviceInit
	FNCALL	_USBDeviceInit,_memset
	FNCALL	_handleFrame,_sendAck
	FNCALL	_handleFrame,_sendDone
	FNCALL	_handleFrame,_sendError
	FNCALL	_sendError,_queueFrame
	FNCALL	_sendDone,_queueFrame
	FNCALL	_sendAck,_queueFrame
	FNCALL	_queueFrame,_proto_build_frame
	FNCALL	_proto_build_frame,_proto_crc16
	FNCALL	_getsUSBUSART,_USBTransferOnePacket
	FNCALL	_CDCTxService,_USBTransferOnePacket
	FNROOT	_main
	FNCALL	_mainISR,_processUSBTasks
	FNCALL	_processUSBTasks,_USBDeviceTasks
	FNCALL	_USBDeviceTasks,_USBCtrlEPAllowStatusStage
	FNCALL	_USBDeviceTasks,_USBCtrlEPService
	FNCALL	_USBDeviceTasks,_USBIncrement1msInternalTimers
	FNCALL	_USBDeviceTasks,_USBStallHandler
	FNCALL	_USBDeviceTasks,_USBSuspend
	FNCALL	_USBDeviceTasks,_USBWakeFromSuspend
	FNCALL	_USBDeviceTasks,_USER_USB_CALLBACK_EVENT_HANDLER
	FNCALL	_USBDeviceTasks,i2_USBDeviceInit
	FNCALL	i2_USBDeviceInit,i2_memset
	FNCALL	_USBWakeFromSuspend,_USER_USB_CALLBACK_EVENT_HANDLER
	FNCALL	_USBSuspend,_USER_USB_CALLBACK_EVENT_HANDLER
	FNCALL	_USBCtrlEPService,_USBCtrlTrfInHandler
	FNCALL	_USBCtrlEPService,_USBCtrlTrfOutHandler
	FNCALL	_USBCtrlEPService,_USBCtrlTrfSetupHandler
	FNCALL	_USBCtrlEPService,_memcpy
	FNCALL	_USBCtrlTrfSetupHandler,_USBCheckStdRequest
	FNCALL	_USBCtrlTrfSetupHandler,_USBCtrlEPServiceComplete
	FNCALL	_USBCtrlTrfSetupHandler,_USER_USB_CALLBACK_EVENT_HANDLER
	FNCALL	_USBCtrlEPServiceComplete,_USBCtrlEPAllowDataStage
	FNCALL	_USBCtrlEPServiceComplete,_USBCtrlEPAllowStatusStage
	FNCALL	_USBCtrlEPAllowDataStage,_USBCtrlTrfTxService
	FNCALL	_USBCheckStdRequest,_USBStdFeatureReqHandler
	FNCALL	_USBCheckStdRequest,_USBStdGetDscHandler
	FNCALL	_USBCheckStdRequest,_USBStdGetStatusHandler
	FNCALL	_USBCheckStdRequest,_USBStdSetCfgHandler
	FNCALL	_USBCheckStdRequest,_USER_USB_CALLBACK_EVENT_HANDLER
	FNCALL	_USBStdSetCfgHandler,_USER_USB_CALLBACK_EVENT_HANDLER
	FNCALL	_USBStdSetCfgHandler,i2_memset
	FNCALL	_USBStdFeatureReqHandler,_USER_USB_CALLBACK_EVENT_HANDLER
	FNCALL	_USER_USB_CALLBACK_EVENT_HANDLER,_CDCInitEP
	FNCALL	_USER_USB_CALLBACK_EVENT_HANDLER,_USBCheckCDCRequest
	FNCALL	_CDCInitEP,_USBEnableEndpoint
	FNCALL	_CDCInitEP,i2_USBTransferOnePacket
	FNCALL	_USBEnableEndpoint,_USBConfigureEndpoint
	FNCALL	_USBCtrlTrfOutHandler,_USBCtrlTrfRxService
	FNCALL	_USBCtrlTrfRxService,_USBCtrlEPAllowStatusStage
	FNCALL	_USBCtrlTrfInHandler,_USBCtrlTrfTxService
	FNCALL	intlevel2,_mainISR
	global	intlevel2
	FNROOT	intlevel2
	global	_USB_SD_Ptr
psect	smallconst,class=SMALLCONST,space=0,reloc=2,noexec
global __psmallconst
__psmallconst:
	db	0
	file	"usb_descriptors.c"
	line	281
_USB_SD_Ptr:
		db	low(_sd000)

		db	low(_sd001)

		db	low(_sd002)

	global __end_of_USB_SD_Ptr
__end_of_USB_SD_Ptr:
	global	_USB_CD_Ptr
psect	smallconst
	file	"usb_descriptors.c"
	line	275
_USB_CD_Ptr:
		db	low(_configDescriptor1)

	global __end_of_USB_CD_Ptr
__end_of_USB_CD_Ptr:
	global	_configDescriptor1
psect	smallconst
	file	"usb_descriptors.c"
	line	174
_configDescriptor1:
	db	low(09h)
	db	low(02h)
	db	low(043h)
	db	low(0)
	db	low(02h)
	db	low(01h)
	db	low(0)
	db	low(0C0h)
	db	low(032h)
	db	low(09h)
	db	low(04h)
	db	low(0)
	db	low(0)
	db	low(01h)
	db	low(02h)
	db	low(02h)
	db	low(01h)
	db	low(0)
	db	low(05h)
	db	low(024h)
	db	low(0)
	db	low(010h)
	db	low(01h)
	db	low(04h)
	db	low(024h)
	db	low(02h)
	db	low(02h)
	db	low(05h)
	db	low(024h)
	db	low(06h)
	db	low(0)
	db	low(01h)
	db	low(05h)
	db	low(024h)
	db	low(01h)
	db	low(0)
	db	low(01h)
	db	low(07h)
	db	low(05h)
	db	low(081h)
	db	low(03h)
	db	low(0Ah)
	db	low(0)
	db	low(02h)
	db	low(09h)
	db	low(04h)
	db	low(01h)
	db	low(0)
	db	low(02h)
	db	low(0Ah)
	db	low(0)
	db	low(0)
	db	low(0)
	db	low(07h)
	db	low(05h)
	db	low(02h)
	db	low(02h)
	db	low(040h)
	db	low(0)
	db	low(0)
	db	low(07h)
	db	low(05h)
	db	low(082h)
	db	low(02h)
	db	low(040h)
	db	low(0)
	db	low(0)
	global __end_of_configDescriptor1
__end_of_configDescriptor1:
	global	_sd002
psect	smallconst
	file	"usb_descriptors.c"
	line	269
_sd002:
	db	low(01Eh)
	db	low(03h)
	dw	(050h)&0ffffh
	dw	(049h)&0ffffh
	dw	(043h)&0ffffh
	dw	(031h)&0ffffh
	dw	(038h)&0ffffh
	dw	(046h)&0ffffh
	dw	(034h)&0ffffh
	dw	(035h)&0ffffh
	dw	(035h)&0ffffh
	dw	(030h)&0ffffh
	dw	(020h)&0ffffh
	dw	(048h)&0ffffh
	dw	(04Dh)&0ffffh
	dw	(049h)&0ffffh
	global __end_of_sd002
__end_of_sd002:
	global	_sd001
psect	smallconst
	file	"usb_descriptors.c"
	line	263
_sd001:
	db	low(014h)
	db	low(03h)
	dw	(044h)&0ffffh
	dw	(06Fh)&0ffffh
	dw	(062h)&0ffffh
	dw	(06Ch)&0ffffh
	dw	(061h)&0ffffh
	dw	(064h)&0ffffh
	dw	(06Fh)&0ffffh
	dw	(072h)&0ffffh
	dw	(061h)&0ffffh
	global __end_of_sd001
__end_of_sd001:
	global	_device_dsc
psect	smallconst
	file	"usb_descriptors.c"
	line	155
_device_dsc:
	db	low(012h)
	db	low(01h)
	dw	(0200h)&0ffffh
	db	low(02h)
	db	low(0)
	db	low(0)
	db	low(020h)
	dw	(04D8h)&0ffffh
	dw	(0Ah)&0ffffh
	dw	(0100h)&0ffffh
	db	low(01h)
	db	low(02h)
	db	low(0)
	db	low(01h)
	global __end_of_device_dsc
__end_of_device_dsc:
	global	_sd000
psect	smallconst
	file	"usb_descriptors.c"
	line	259
_sd000:
	db	low(04h)
	db	low(03h)
	dw	(0409h)&0ffffh
	global __end_of_sd000
__end_of_sd000:
	global	_USB_SD_Ptr
	global	_USB_CD_Ptr
	global	_configDescriptor1
	global	_sd002
	global	_sd001
	global	_device_dsc
	global	_sd000
	global	_outPipes
	global	_pBDTEntryIn
	global	_inPipes
	global	_CDCDataOutHandle
	global	_pBDTEntryEP0OutNext
	global	_pBDTEntryEP0OutCurrent
	global	_cdc_tx_len
	global	_cdc_rx_len
	global	_USBDeferOUTDataStagePackets
	global	_USBDeferINDataStagePackets
	global	_USBStatusStageEnabledFlag2
	global	_USBStatusStageEnabledFlag1
	global	_USBDeferStatusStagePacket
	global	_USBStatusStageTimeoutCounter
	global	_BothEP0OutUOWNsSet
	global	_endpoint_number
	global	_USBBusIsSuspended
	global	_RemoteWakeup
	global	_controlTransferState
	global	_shortPacketStatus
	global	_USBDeviceState
	global	_txHead
	global	_cdc_trf_state
	global	_USTATcopy
	global	_USBActiveConfiguration
	global	_pBDTEntryOut
	global	_USB1msTickCount
	global	_systemMs
	global	_ep_data_out
	global	_ep_data_in
	global	_CDCDataInHandle
	global	_control_signal_bitmap
	global	_cdc_mem_type
	global	_USBTicksSinceSuspendEnd
	global	_txBusy
	global	_txCount
	global	_txTail
	global	_USBAlternateInterface
	global	_txQueueLen
	global	_pCDCDst
	global	_pCDCSrc
	global	_pDst
	global	_readBuffer
	global	_dummy_encapsulated_cmd_response
	global	_line_coding
	global	_txQueue
	global	_cdc_data_rx

	DABS	1,1344,64,_cdc_data_rx
	global	_cdc_data_tx

	DABS	1,1280,64,_cdc_data_tx
	global	_BDT

	DABS	1,1024,48,_BDT
	global	_CtrlTrfData

	DABS	1,1104,32,_CtrlTrfData
	global	_SetupPkt

	DABS	1,1072,8,_SetupPkt
	global	_UEP0bits
_UEP0bits	set	0xF70
	global	_IPR2bits
_IPR2bits	set	0xFA2
	global	_UCON
_UCON	set	0xF6D
	global	_USTAT
_USTAT	set	0xF6C
	global	_UIEbits
_UIEbits	set	0xF69
	global	_UIRbits
_UIRbits	set	0xF68
	global	_UADDR
_UADDR	set	0xF6E
	global	_UIE
_UIE	set	0xF69
	global	_UEIE
_UEIE	set	0xF6B
	global	_UCFG
_UCFG	set	0xF6F
	global	_UIR
_UIR	set	0xF68
	global	_UEIR
_UEIR	set	0xF6A
	global	_UCONbits
_UCONbits	set	0xF6D
	global	_PIR2bits
_PIR2bits	set	0xFA1
	global	_PIE2bits
_PIE2bits	set	0xFA0
	global	_INTCONbits
_INTCONbits	set	0xFF2
	global	_IPR1bits
_IPR1bits	set	0xF9F
	global	_PIE1bits
_PIE1bits	set	0xF9D
	global	_PIR1bits
_PIR1bits	set	0xF9E
	global	_TMR1L
_TMR1L	set	0xFCE
	global	_TMR1H
_TMR1H	set	0xFCF
	global	_T1CONbits
_T1CONbits	set	0xFCD
	global	_T1CON
_T1CON	set	0xFCD
	global	_UEP1
_UEP1	set	0xF71
	global	_UEP0
_UEP0	set	0xF70
; #config settings
	config pad_punits      = on
	config apply_mask      = off
	config ignore_cmsgs    = off
	config default_configs = off
	config default_idlocs  = off
	config PLLDIV = "2"
	config CPUDIV = "OSC1_PLL2"
	config USBDIV = "2"
	config FOSC = "HSPLL_HS"
	config FCMEN = "OFF"
	config IESO = "OFF"
	config PWRT = "OFF"
	config BOR = "OFF"
	config BORV = "3"
	config VREGEN = "ON"
	config WDT = "OFF"
	config WDTPS = "32768"
	config CCP2MX = "ON"
	config PBADEN = "ON"
	config LPT1OSC = "OFF"
	config MCLRE = "ON"
	config STVREN = "ON"
	config LVP = "OFF"
	config ICPRT = "OFF"
	config XINST = "OFF"
	config CP0 = "OFF"
	config CP1 = "OFF"
	config CP2 = "OFF"
	config CP3 = "OFF"
	config CPB = "OFF"
	config CPD = "OFF"
	config WRT0 = "OFF"
	config WRT1 = "OFF"
	config WRT2 = "OFF"
	config WRT3 = "OFF"
	config WRTC = "OFF"
	config WRTB = "OFF"
	config WRTD = "OFF"
	config EBTR0 = "OFF"
	config EBTR1 = "OFF"
	config EBTR2 = "OFF"
	config EBTR3 = "OFF"
	config EBTRB = "OFF"
	file	"D:\Trabajo\Dobladora\pic\build\dobladora_pic.s"
	line	#
psect	cinit,class=CODE,delta=1,reloc=2
global __pcinit
__pcinit:
global start_initialization
start_initialization:

global __initialization
__initialization:
psect	bssCOMRAM,class=COMRAM,space=1,noexec,lowdata
global __pbssCOMRAM
__pbssCOMRAM:
	global	_outPipes
_outPipes:
       ds      7
	global	_pBDTEntryIn
_pBDTEntryIn:
       ds      6
	global	_inPipes
_inPipes:
       ds      5
	global	_CDCDataOutHandle
_CDCDataOutHandle:
       ds      2
	global	_pBDTEntryEP0OutNext
_pBDTEntryEP0OutNext:
       ds      2
	global	_pBDTEntryEP0OutCurrent
_pBDTEntryEP0OutCurrent:
       ds      2
	global	_cdc_tx_len
_cdc_tx_len:
       ds      1
	global	_cdc_rx_len
_cdc_rx_len:
       ds      1
	global	_USBDeferOUTDataStagePackets
_USBDeferOUTDataStagePackets:
       ds      1
	global	_USBDeferINDataStagePackets
_USBDeferINDataStagePackets:
       ds      1
	global	_USBStatusStageEnabledFlag2
_USBStatusStageEnabledFlag2:
       ds      1
	global	_USBStatusStageEnabledFlag1
_USBStatusStageEnabledFlag1:
       ds      1
	global	_USBDeferStatusStagePacket
_USBDeferStatusStagePacket:
       ds      1
	global	_USBStatusStageTimeoutCounter
_USBStatusStageTimeoutCounter:
       ds      1
	global	_BothEP0OutUOWNsSet
_BothEP0OutUOWNsSet:
       ds      1
	global	_endpoint_number
_endpoint_number:
       ds      1
	global	_USBBusIsSuspended
_USBBusIsSuspended:
       ds      1
	global	_RemoteWakeup
_RemoteWakeup:
       ds      1
	global	_controlTransferState
_controlTransferState:
       ds      1
	global	_shortPacketStatus
_shortPacketStatus:
       ds      1
	global	_USBDeviceState
_USBDeviceState:
       ds      1
_txHead:
       ds      1
	global	_cdc_trf_state
_cdc_trf_state:
       ds      1
	global	_USTATcopy
_USTATcopy:
       ds      1
	global	_USBActiveConfiguration
_USBActiveConfiguration:
       ds      1
psect	bssBANK0,class=BANK0,space=1,noexec,lowdata
global __pbssBANK0
__pbssBANK0:
	global	_pBDTEntryOut
_pBDTEntryOut:
       ds      6
	global	_USB1msTickCount
_USB1msTickCount:
       ds      4
_systemMs:
       ds      4
	global	_ep_data_out
_ep_data_out:
       ds      3
	global	_ep_data_in
_ep_data_in:
       ds      3
	global	_CDCDataInHandle
_CDCDataInHandle:
       ds      2
	global	_control_signal_bitmap
_control_signal_bitmap:
       ds      1
	global	_cdc_mem_type
_cdc_mem_type:
       ds      1
	global	_USBTicksSinceSuspendEnd
_USBTicksSinceSuspendEnd:
       ds      1
_txBusy:
       ds      1
_txCount:
       ds      1
_txTail:
       ds      1
	global	_USBAlternateInterface
_USBAlternateInterface:
       ds      2
psect	bssBANK1,class=BANK1,space=1,noexec,lowdata
global __pbssBANK1
__pbssBANK1:
	global	_cdc_notice
	global	_cdc_notice
_cdc_notice:
       ds      10
	global	_BaudRateGen
	global	_BaudRateGen
_BaudRateGen:
       ds      4
_txQueueLen:
       ds      4
	global	_pCDCDst
_pCDCDst:
       ds      2
	global	_pCDCSrc
_pCDCSrc:
       ds      2
	global	_pDst
_pDst:
       ds      2
_readBuffer:
       ds      64
	global	_dummy_encapsulated_cmd_response
_dummy_encapsulated_cmd_response:
       ds      8
	global	_line_coding
_line_coding:
       ds      7
psect	bssBANK2,class=BANK2,space=1,noexec,lowdata
global __pbssBANK2
__pbssBANK2:
_txQueue:
       ds      168
	file	"D:\Trabajo\Dobladora\pic\build\dobladora_pic.s"
	line	#
psect	cinit
; Clear objects allocated to BANK2 (168 bytes)
	global __pbssBANK2
lfsr	0,__pbssBANK2
movlw	168
clear_0:
clrf	postinc0,c
decf	wreg
bnz	clear_0
; Clear objects allocated to BANK1 (103 bytes)
	global __pbssBANK1
lfsr	0,__pbssBANK1
movlw	103
clear_1:
clrf	postinc0,c
decf	wreg
bnz	clear_1
; Clear objects allocated to BANK0 (30 bytes)
	global __pbssBANK0
lfsr	0,__pbssBANK0
movlw	30
clear_2:
clrf	postinc0,c
decf	wreg
bnz	clear_2
; Clear objects allocated to COMRAM (43 bytes)
	global __pbssCOMRAM
lfsr	0,__pbssCOMRAM
movlw	43
clear_3:
clrf	postinc0,c
decf	wreg
bnz	clear_3
psect cinit,class=CODE,delta=1
global end_of_initialization,__end_of__initialization

;End of C runtime variable initialization code

end_of_initialization:
__end_of__initialization:
	bcf int$flags,0,c ;clear compiler interrupt flag (level 1)
	bcf int$flags,1,c ;clear compiler interrupt flag (level 2)
	GLOBAL	__Lmediumconst
	movlw	low highword(__Lmediumconst)
	movwf	tblptru
movlb 0
goto _main	;jump to C main() function
psect	cstackBANK1,class=BANK1,space=1,noexec,lowdata
global __pcstackBANK1
__pcstackBANK1:
	global	main@numRead
main@numRead:	; 1 bytes @ 0x0
	ds   1
	global	main@wasReady
main@wasReady:	; 1 bytes @ 0x1
	ds   1
	global	main@hbData
main@hbData:	; 1 bytes @ 0x2
	ds   1
	global	main@lastHeartbeatMs
main@lastHeartbeatMs:	; 4 bytes @ 0x3
	ds   4
	global	main@hbSeq
main@hbSeq:	; 1 bytes @ 0x7
	ds   1
	global	main@now
main@now:	; 4 bytes @ 0x8
	ds   4
	global	main@i
main@i:	; 1 bytes @ 0xC
	ds   1
	global	main@usbReady
main@usbReady:	; 1 bytes @ 0xD
	ds   1
	global	main@frame
main@frame:	; 38 bytes @ 0xE
	ds   38
	global	main@parser
main@parser:	; 42 bytes @ 0x34
	ds   42
psect	cstackBANK0,class=BANK0,space=1,noexec,lowdata
global __pcstackBANK0
__pcstackBANK0:
?_putUSBUSART:	; 1 bytes @ 0x0
?_proto_parser_init:	; 1 bytes @ 0x0
?_memset:	; 2 bytes @ 0x0
	global	?_USBTransferOnePacket
?_USBTransferOnePacket:	; 2 bytes @ 0x0
	global	?_proto_crc16
?_proto_crc16:	; 2 bytes @ 0x0
	global	USBTransferOnePacket@dir
USBTransferOnePacket@dir:	; 1 bytes @ 0x0
	global	proto_crc16@data
proto_crc16@data:	; 2 bytes @ 0x0
	global	proto_parser_init@parser
proto_parser_init@parser:	; 2 bytes @ 0x0
	global	_isUSBReady$623
_isUSBReady$623:	; 2 bytes @ 0x0
	global	putUSBUSART@data
putUSBUSART@data:	; 2 bytes @ 0x0
	global	memset@dest
memset@dest:	; 2 bytes @ 0x0
??_isUSBReady:	; 1 bytes @ 0x0
??_USBDeviceAttach:	; 1 bytes @ 0x0
??_timer1Init:	; 1 bytes @ 0x0
	ds   1
	global	USBTransferOnePacket@data
USBTransferOnePacket@data:	; 2 bytes @ 0x1
	ds   1
	global	proto_crc16@len
proto_crc16@len:	; 1 bytes @ 0x2
	global	putUSBUSART@length
putUSBUSART@length:	; 1 bytes @ 0x2
	global	memset@c
memset@c:	; 2 bytes @ 0x2
??_proto_parser_init:	; 1 bytes @ 0x2
	ds   1
	global	USBTransferOnePacket@len
USBTransferOnePacket@len:	; 1 bytes @ 0x3
??_putUSBUSART:	; 1 bytes @ 0x3
??_serviceTx:	; 1 bytes @ 0x3
??_proto_crc16:	; 1 bytes @ 0x3
	ds   1
	global	memset@n
memset@n:	; 2 bytes @ 0x4
??_USBTransferOnePacket:	; 1 bytes @ 0x4
	ds   2
	global	proto_crc16@i
proto_crc16@i:	; 1 bytes @ 0x6
	global	memset@p
memset@p:	; 2 bytes @ 0x6
??_memset:	; 1 bytes @ 0x6
	ds   1
	global	proto_crc16@bit
proto_crc16@bit:	; 1 bytes @ 0x7
	ds   1
	global	USBDeviceInit@i
USBDeviceInit@i:	; 1 bytes @ 0x8
	global	USBTransferOnePacket@ep
USBTransferOnePacket@ep:	; 1 bytes @ 0x8
	global	proto_crc16@crc
proto_crc16@crc:	; 2 bytes @ 0x8
??_USBDeviceInit:	; 1 bytes @ 0x8
	ds   1
	global	USBTransferOnePacket@handle
USBTransferOnePacket@handle:	; 2 bytes @ 0x9
??_initUSBLib:	; 1 bytes @ 0x9
	ds   1
?_proto_build_frame:	; 1 bytes @ 0xA
?_proto_parse_byte:	; 1 bytes @ 0xA
	global	proto_parse_byte@parser
proto_parse_byte@parser:	; 2 bytes @ 0xA
	global	proto_build_frame@out
proto_build_frame@out:	; 2 bytes @ 0xA
	ds   1
?_getsUSBUSART:	; 1 bytes @ 0xB
	global	CDCTxService@i
CDCTxService@i:	; 1 bytes @ 0xB
	global	getsUSBUSART@buffer
getsUSBUSART@buffer:	; 2 bytes @ 0xB
??_CDCTxService:	; 1 bytes @ 0xB
	ds   1
	global	proto_parse_byte@byte
proto_parse_byte@byte:	; 1 bytes @ 0xC
	global	proto_build_frame@node
proto_build_frame@node:	; 1 bytes @ 0xC
	global	CDCTxService@byte_to_send
CDCTxService@byte_to_send:	; 1 bytes @ 0xC
	ds   1
	global	proto_build_frame@type
proto_build_frame@type:	; 1 bytes @ 0xD
	global	getsUSBUSART@len
getsUSBUSART@len:	; 1 bytes @ 0xD
	global	proto_parse_byte@out
proto_parse_byte@out:	; 2 bytes @ 0xD
	ds   1
	global	proto_build_frame@flags
proto_build_frame@flags:	; 1 bytes @ 0xE
??_getsUSBUSART:	; 1 bytes @ 0xE
	ds   1
	global	proto_build_frame@seq
proto_build_frame@seq:	; 1 bytes @ 0xF
??_proto_parse_byte:	; 1 bytes @ 0xF
	ds   1
	global	proto_build_frame@data
proto_build_frame@data:	; 2 bytes @ 0x10
	ds   2
	global	proto_build_frame@len
proto_build_frame@len:	; 1 bytes @ 0x12
	ds   1
	global	proto_parse_byte@expected
proto_parse_byte@expected:	; 2 bytes @ 0x13
??_proto_build_frame:	; 1 bytes @ 0x13
	ds   2
	global	proto_parse_byte@received
proto_parse_byte@received:	; 2 bytes @ 0x15
	global	proto_build_frame@crc
proto_build_frame@crc:	; 2 bytes @ 0x15
	ds   2
	global	_proto_parse_byte$424
_proto_parse_byte$424:	; 1 bytes @ 0x17
	global	proto_build_frame@i
proto_build_frame@i:	; 1 bytes @ 0x17
	ds   1
?_queueFrame:	; 1 bytes @ 0x18
	global	queueFrame@type
queueFrame@type:	; 1 bytes @ 0x18
	global	proto_parse_byte@i
proto_parse_byte@i:	; 1 bytes @ 0x18
	ds   1
	global	queueFrame@flags
queueFrame@flags:	; 1 bytes @ 0x19
	ds   1
	global	queueFrame@seq
queueFrame@seq:	; 1 bytes @ 0x1A
	ds   1
	global	queueFrame@data
queueFrame@data:	; 2 bytes @ 0x1B
	ds   2
	global	queueFrame@len
queueFrame@len:	; 1 bytes @ 0x1D
	ds   1
	global	queueFrame@node
queueFrame@node:	; 1 bytes @ 0x1E
??_queueFrame:	; 1 bytes @ 0x1E
	ds   1
	global	queueFrame@n
queueFrame@n:	; 1 bytes @ 0x1F
	ds   1
?_sendAck:	; 1 bytes @ 0x20
?_sendDone:	; 1 bytes @ 0x20
?_sendError:	; 1 bytes @ 0x20
	global	sendAck@frame
sendAck@frame:	; 2 bytes @ 0x20
	global	sendDone@frame
sendDone@frame:	; 2 bytes @ 0x20
	global	sendError@frame
sendError@frame:	; 2 bytes @ 0x20
	ds   2
	global	sendDone@op
sendDone@op:	; 1 bytes @ 0x22
	global	sendError@op
sendError@op:	; 1 bytes @ 0x22
??_sendAck:	; 1 bytes @ 0x22
	ds   1
	global	sendError@code
sendError@code:	; 1 bytes @ 0x23
??_sendDone:	; 1 bytes @ 0x23
	ds   1
	global	sendError@data
sendError@data:	; 2 bytes @ 0x24
??_sendError:	; 1 bytes @ 0x24
	ds   2
?_handleFrame:	; 1 bytes @ 0x26
	global	handleFrame@frame
handleFrame@frame:	; 2 bytes @ 0x26
	ds   2
??_handleFrame:	; 1 bytes @ 0x28
	ds   1
	global	handleFrame@acknowledges
handleFrame@acknowledges:	; 1 bytes @ 0x29
	ds   1
	global	handleFrame@op
handleFrame@op:	; 1 bytes @ 0x2A
	ds   1
??_main:	; 1 bytes @ 0x2B
	ds   4
psect	cstackCOMRAM,class=COMRAM,space=1,noexec,lowdata
global __pcstackCOMRAM
__pcstackCOMRAM:
?_initUSBLib:	; 1 bytes @ 0x0
?_isUSBReady:	; 1 bytes @ 0x0
?_CDCTxService:	; 1 bytes @ 0x0
?_processUSBTasks:	; 1 bytes @ 0x0
?_USBDeviceInit:	; 1 bytes @ 0x0
?_USBDeviceAttach:	; 1 bytes @ 0x0
?_USBDeviceTasks:	; 1 bytes @ 0x0
?_USBWakeFromSuspend:	; 1 bytes @ 0x0
?_USBSuspend:	; 1 bytes @ 0x0
?_USBIncrement1msInternalTimers:	; 1 bytes @ 0x0
?_USBCtrlEPAllowStatusStage:	; 1 bytes @ 0x0
?_USBStallHandler:	; 1 bytes @ 0x0
?_USBCtrlEPService:	; 1 bytes @ 0x0
?_USBConfigureEndpoint:	; 1 bytes @ 0x0
?_USBCtrlTrfTxService:	; 1 bytes @ 0x0
?_USBCtrlTrfSetupHandler:	; 1 bytes @ 0x0
?_USBCtrlTrfOutHandler:	; 1 bytes @ 0x0
?_USBCtrlTrfInHandler:	; 1 bytes @ 0x0
?_USBCheckStdRequest:	; 1 bytes @ 0x0
?_USBStdFeatureReqHandler:	; 1 bytes @ 0x0
?_timer1Init:	; 1 bytes @ 0x0
?_serviceTx:	; 1 bytes @ 0x0
?_main:	; 1 bytes @ 0x0
?_mainISR:	; 1 bytes @ 0x0
?_USBCtrlEPAllowDataStage:	; 1 bytes @ 0x0
?_USBCtrlEPServiceComplete:	; 1 bytes @ 0x0
?_USBCtrlTrfRxService:	; 1 bytes @ 0x0
?_USBStdSetCfgHandler:	; 1 bytes @ 0x0
?_USBStdGetDscHandler:	; 1 bytes @ 0x0
?_USBStdGetStatusHandler:	; 1 bytes @ 0x0
?_USBCheckCDCRequest:	; 1 bytes @ 0x0
?_CDCInitEP:	; 1 bytes @ 0x0
?i2_USBDeviceInit:	; 1 bytes @ 0x0
?_memcpy:	; 2 bytes @ 0x0
	global	?i2_USBTransferOnePacket
?i2_USBTransferOnePacket:	; 2 bytes @ 0x0
?i2_memset:	; 2 bytes @ 0x0
	global	USBConfigureEndpoint@direction
USBConfigureEndpoint@direction:	; 1 bytes @ 0x0
	global	USBCtrlTrfTxService@byteToSend
USBCtrlTrfTxService@byteToSend:	; 1 bytes @ 0x0
	global	USBCtrlTrfRxService@i
USBCtrlTrfRxService@i:	; 1 bytes @ 0x0
	global	i2USBTransferOnePacket@dir
i2USBTransferOnePacket@dir:	; 1 bytes @ 0x0
	global	USBStdGetStatusHandler@p
USBStdGetStatusHandler@p:	; 2 bytes @ 0x0
	global	memcpy@d1
memcpy@d1:	; 2 bytes @ 0x0
	global	i2memset@dest
i2memset@dest:	; 2 bytes @ 0x0
??_USBIncrement1msInternalTimers:	; 1 bytes @ 0x0
??_USBCtrlEPAllowStatusStage:	; 1 bytes @ 0x0
??_USBStallHandler:	; 1 bytes @ 0x0
??_USBCtrlTrfTxService:	; 1 bytes @ 0x0
??_USBCtrlTrfRxService:	; 1 bytes @ 0x0
??_USBStdGetDscHandler:	; 1 bytes @ 0x0
??_USBStdGetStatusHandler:	; 1 bytes @ 0x0
??_USBCheckCDCRequest:	; 1 bytes @ 0x0
	ds   1
	global	USBCtrlTrfRxService@byteToRead
USBCtrlTrfRxService@byteToRead:	; 1 bytes @ 0x1
	global	USBCtrlTrfInHandler@lastDTS
USBCtrlTrfInHandler@lastDTS:	; 1 bytes @ 0x1
	global	i2USBTransferOnePacket@data
i2USBTransferOnePacket@data:	; 2 bytes @ 0x1
??_USBConfigureEndpoint:	; 1 bytes @ 0x1
??_USBCtrlTrfInHandler:	; 1 bytes @ 0x1
??_USBCtrlEPAllowDataStage:	; 1 bytes @ 0x1
??_USBCtrlEPServiceComplete:	; 1 bytes @ 0x1
	ds   1
	global	memcpy@s1
memcpy@s1:	; 2 bytes @ 0x2
	global	i2memset@c
i2memset@c:	; 2 bytes @ 0x2
??_USBCtrlTrfOutHandler:	; 1 bytes @ 0x2
	ds   1
	global	i2USBTransferOnePacket@len
i2USBTransferOnePacket@len:	; 1 bytes @ 0x3
	ds   1
	global	memcpy@n
memcpy@n:	; 2 bytes @ 0x4
	global	i2memset@n
i2memset@n:	; 2 bytes @ 0x4
??i2_USBTransferOnePacket:	; 1 bytes @ 0x4
	ds   2
	global	memcpy@d
memcpy@d:	; 2 bytes @ 0x6
	global	i2memset@p
i2memset@p:	; 2 bytes @ 0x6
??_memcpy:	; 1 bytes @ 0x6
??i2_memset:	; 1 bytes @ 0x6
	ds   1
	global	USBConfigureEndpoint@EPNum
USBConfigureEndpoint@EPNum:	; 1 bytes @ 0x7
	ds   1
	global	i2USBDeviceInit@i
i2USBDeviceInit@i:	; 1 bytes @ 0x8
	global	i2USBTransferOnePacket@ep
i2USBTransferOnePacket@ep:	; 1 bytes @ 0x8
	global	USBConfigureEndpoint@handle
USBConfigureEndpoint@handle:	; 2 bytes @ 0x8
	global	memcpy@s
memcpy@s:	; 2 bytes @ 0x8
??i2_USBDeviceInit:	; 1 bytes @ 0x8
	ds   1
	global	i2USBTransferOnePacket@handle
i2USBTransferOnePacket@handle:	; 2 bytes @ 0x9
	ds   1
?_USBEnableEndpoint:	; 1 bytes @ 0xA
	global	USBEnableEndpoint@options
USBEnableEndpoint@options:	; 1 bytes @ 0xA
	global	memcpy@tmp
memcpy@tmp:	; 1 bytes @ 0xA
	ds   1
	global	USBEnableEndpoint@p
USBEnableEndpoint@p:	; 2 bytes @ 0xB
??_USBEnableEndpoint:	; 1 bytes @ 0xB
	ds   2
	global	USBEnableEndpoint@ep
USBEnableEndpoint@ep:	; 1 bytes @ 0xD
	ds   1
?_USER_USB_CALLBACK_EVENT_HANDLER:	; 1 bytes @ 0xE
	global	USER_USB_CALLBACK_EVENT_HANDLER@event
USER_USB_CALLBACK_EVENT_HANDLER@event:	; 2 bytes @ 0xE
??_CDCInitEP:	; 1 bytes @ 0xE
	ds   2
	global	USER_USB_CALLBACK_EVENT_HANDLER@pdata
USER_USB_CALLBACK_EVENT_HANDLER@pdata:	; 2 bytes @ 0x10
	ds   2
	global	USER_USB_CALLBACK_EVENT_HANDLER@size
USER_USB_CALLBACK_EVENT_HANDLER@size:	; 2 bytes @ 0x12
	ds   2
??_USER_USB_CALLBACK_EVENT_HANDLER:	; 1 bytes @ 0x14
	ds   2
	global	USBStdSetCfgHandler@i
USBStdSetCfgHandler@i:	; 1 bytes @ 0x16
??_USBWakeFromSuspend:	; 1 bytes @ 0x16
??_USBSuspend:	; 1 bytes @ 0x16
??_USBStdFeatureReqHandler:	; 1 bytes @ 0x16
??_USBStdSetCfgHandler:	; 1 bytes @ 0x16
	ds   2
	global	USBStdFeatureReqHandler@pUEP
USBStdFeatureReqHandler@pUEP:	; 2 bytes @ 0x18
	ds   2
	global	USBStdFeatureReqHandler@current_ep_data
USBStdFeatureReqHandler@current_ep_data:	; 1 bytes @ 0x1A
	ds   1
	global	USBStdFeatureReqHandler@p
USBStdFeatureReqHandler@p:	; 2 bytes @ 0x1B
	ds   2
??_USBCheckStdRequest:	; 1 bytes @ 0x1D
	ds   1
??_USBCtrlEPService:	; 1 bytes @ 0x1E
??_USBCtrlTrfSetupHandler:	; 1 bytes @ 0x1E
	ds   1
	global	USBDeviceTasks@i
USBDeviceTasks@i:	; 1 bytes @ 0x1F
??_USBDeviceTasks:	; 1 bytes @ 0x1F
	ds   1
??_processUSBTasks:	; 1 bytes @ 0x20
??_mainISR:	; 1 bytes @ 0x20
	ds   10
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    143
;!    Data        0
;!    BSS         344
;!    Persistent  0
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMRAM           94     42      85
;!    BANK0           160     47      77
;!    BANK1           256     94     197
;!    BANK2           256      0     168
;!    BANK3           256      0       0
;!    BANK4hh         144      0       0
;!    BANK4hl          24      0       0
;!    BANK5h          128      0       0
;!    BANK6           256      0       0
;!    BANK7           256      0       0

;!
;!Pointer List with Targets:
;!
;!    CDCDataInHandle	PTR void  size(2) Largest target is 2047
;!		 -> BDT(ABS[48]), RAM(DATA[2047]), NULL(NULL[0]), 
;!
;!    CDCDataOutHandle	PTR void  size(2) Largest target is 2047
;!		 -> BDT(ABS[48]), RAM(DATA[2047]), NULL(NULL[0]), 
;!
;!    getsUSBUSART@buffer	PTR unsigned char  size(2) Largest target is 64
;!		 -> readBuffer(BANK1[64]), 
;!
;!    handleFrame@frame	PTR const struct . size(2) Largest target is 38
;!		 -> main@frame(BANK1[38]), 
;!
;!    inPipes$pSrc$bRam	PTR unsigned char  size(2) Largest target is 67
;!		 -> configDescriptor1(CODE[67]), CtrlTrfData(ABS[32]), device_dsc(CODE[18]), dummy_encapsulated_cmd_response(BANK1[8]), 
;!		 -> line_coding(BANK1[7]), sd000(CODE[4]), sd001(CODE[20]), sd002(CODE[30]), 
;!		 -> USBActiveConfiguration(COMRAM[1]), USBAlternateInterface(BANK0[2]), 
;!
;!    inPipes$pSrc$bRom	PTR const unsigned char  size(2) Largest target is 0
;!
;!    inPipes$pSrc$wRam	PTR unsigned short  size(2) Largest target is 67
;!		 -> configDescriptor1(CODE[67]), CtrlTrfData(ABS[32]), device_dsc(CODE[18]), dummy_encapsulated_cmd_response(BANK1[8]), 
;!		 -> line_coding(BANK1[7]), sd000(CODE[4]), sd001(CODE[20]), sd002(CODE[30]), 
;!		 -> USBActiveConfiguration(COMRAM[1]), USBAlternateInterface(BANK0[2]), 
;!
;!    inPipes$pSrc$wRom	PTR const unsigned short  size(2) Largest target is 0
;!
;!    memcpy@d	PTR unsigned char  size(2) Largest target is 8
;!		 -> SetupPkt(ABS[8]), 
;!
;!    memcpy@d1	PTR void  size(2) Largest target is 8
;!		 -> SetupPkt(ABS[8]), 
;!
;!    memcpy@s	PTR const unsigned char  size(2) Largest target is 2047
;!		 -> CtrlTrfData(ABS[32]), RAM(DATA[2047]), SetupPkt(ABS[8]), 
;!
;!    memcpy@s1	PTR const void  size(2) Largest target is 2047
;!		 -> CtrlTrfData(ABS[32]), RAM(DATA[2047]), SetupPkt(ABS[8]), 
;!
;!    memset@dest	PTR void  size(2) Largest target is 48
;!		 -> BDT(ABS[48]), UEP1(BIGSFR[1]), USBAlternateInterface(BANK0[2]), 
;!
;!    memset@p	PTR unsigned char  size(2) Largest target is 48
;!		 -> BDT(ABS[48]), UEP1(BIGSFR[1]), USBAlternateInterface(BANK0[2]), 
;!
;!    outPipes$pDst$bRam	PTR unsigned char  size(2) Largest target is 7
;!		 -> line_coding(BANK1[7]), line_coding$_byte(BANK1[7]), 
;!
;!    outPipes$pDst$wRam	PTR unsigned short  size(2) Largest target is 0
;!
;!    outPipes$pFunc	PTR FTN()void  size(2) Largest target is 0
;!		 -> NULL(NULL[0]), 
;!
;!    pBDTEntryEP0OutCurrent	PTR volatile struct __BDT size(2) Largest target is 48
;!		 -> BDT(ABS[48]), NULL(NULL[0]), 
;!
;!    pBDTEntryEP0OutNext	PTR volatile struct __BDT size(2) Largest target is 2047
;!		 -> BDT(ABS[48]), RAM(DATA[2047]), NULL(NULL[0]), 
;!
;!    pBDTEntryIn	PTR volatile struct __BDT[3] size(2) Largest target is 2047
;!		 -> BDT(ABS[48]), RAM(DATA[2047]), NULL(NULL[0]), 
;!
;!    pBDTEntryOut	PTR volatile struct __BDT[3] size(2) Largest target is 2047
;!		 -> BDT(ABS[48]), RAM(DATA[2047]), NULL(NULL[0]), 
;!
;!    pCDCDst$bRam	PTR unsigned char  size(2) Largest target is 0
;!
;!    pCDCDst$bRom	PTR const unsigned char  size(2) Largest target is 0
;!
;!    pCDCDst$wRam	PTR unsigned short  size(2) Largest target is 0
;!
;!    pCDCDst$wRom	PTR const unsigned short  size(2) Largest target is 0
;!
;!    pCDCSrc$bRam	PTR unsigned char  size(2) Largest target is 0
;!
;!    pCDCSrc$bRom	PTR const unsigned char  size(2) Largest target is 0
;!
;!    pCDCSrc$wRam	PTR unsigned short  size(2) Largest target is 0
;!
;!    pCDCSrc$wRom	PTR const unsigned short  size(2) Largest target is 0
;!
;!    pDst	PTR volatile unsigned char  size(2) Largest target is 32
;!		 -> CtrlTrfData(ABS[32]), NULL(NULL[0]), 
;!
;!    proto_build_frame@data	PTR const unsigned char  size(2) Largest target is 2
;!		 -> main@hbData(BANK1[1]), sendDone@op(BANK0[1]), sendError@data(BANK0[2]), NULL(NULL[0]), 
;!
;!    proto_build_frame@out	PTR unsigned char  size(2) Largest target is 168
;!		 -> txQueue(BANK2[168]), 
;!
;!    proto_crc16@data	PTR const unsigned char  size(2) Largest target is 168
;!		 -> main@parser(BANK1[42]), parser$buf(COMRAM[38]), txQueue(BANK2[168]), 
;!
;!    proto_parse_byte@out	PTR struct . size(2) Largest target is 38
;!		 -> main@frame(BANK1[38]), 
;!
;!    proto_parse_byte@parser	PTR struct . size(2) Largest target is 42
;!		 -> main@parser(BANK1[42]), 
;!
;!    proto_parser_init@parser	PTR struct . size(2) Largest target is 42
;!		 -> main@parser(BANK1[42]), 
;!
;!    putUSBUSART@data	PTR unsigned char  size(2) Largest target is 168
;!		 -> txQueue(BANK2[168]), 
;!
;!    queueFrame@data	PTR const unsigned char  size(2) Largest target is 2
;!		 -> main@hbData(BANK1[1]), sendDone@op(BANK0[1]), sendError@data(BANK0[2]), NULL(NULL[0]), 
;!
;!    S2287_POINTER$bRam	PTR unsigned char  size(2) Largest target is 0
;!
;!    S2287_POINTER$bRom	PTR const unsigned char  size(2) Largest target is 0
;!
;!    S2287_POINTER$wRam	PTR unsigned short  size(2) Largest target is 0
;!
;!    S2287_POINTER$wRom	PTR const unsigned short  size(2) Largest target is 0
;!
;!    S752$bRam	PTR unsigned char  size(2) Largest target is 67
;!		 -> configDescriptor1(CODE[67]), CtrlTrfData(ABS[32]), device_dsc(CODE[18]), dummy_encapsulated_cmd_response(BANK1[8]), 
;!		 -> line_coding(BANK1[7]), sd000(CODE[4]), sd001(CODE[20]), sd002(CODE[30]), 
;!		 -> USBActiveConfiguration(COMRAM[1]), USBAlternateInterface(BANK0[2]), 
;!
;!    S752$bRom	PTR const unsigned char  size(2) Largest target is 0
;!
;!    S752$wRam	PTR unsigned short  size(2) Largest target is 0
;!
;!    S752$wRom	PTR const unsigned short  size(2) Largest target is 0
;!
;!    S776$bRam	PTR unsigned char  size(2) Largest target is 7
;!		 -> line_coding(BANK1[7]), 
;!
;!    S776$wRam	PTR unsigned short  size(2) Largest target is 0
;!
;!    S786$pFunc	PTR FTN()void  size(2) Largest target is 0
;!		 -> NULL(NULL[0]), 
;!
;!    sendAck@frame	PTR const struct . size(2) Largest target is 38
;!		 -> main@frame(BANK1[38]), 
;!
;!    sendDone@frame	PTR const struct . size(2) Largest target is 38
;!		 -> main@frame(BANK1[38]), 
;!
;!    sendError@frame	PTR const struct . size(2) Largest target is 38
;!		 -> main@frame(BANK1[38]), 
;!
;!    sp__memcpy	PTR void  size(2) Largest target is 8
;!		 -> SetupPkt(ABS[8]), 
;!
;!    sp__memset	PTR void  size(2) Largest target is 48
;!		 -> BDT(ABS[48]), UEP1(BIGSFR[1]), USBAlternateInterface(BANK0[2]), 
;!
;!    sp__USBTransferOnePacket	PTR void  size(2) Largest target is 2047
;!		 -> BDT(ABS[48]), RAM(DATA[2047]), NULL(NULL[0]), 
;!
;!    USB_CD_Ptr	const PTR const unsigned char [1] size(1) Largest target is 67
;!		 -> configDescriptor1(CODE[67]), 
;!
;!    USB_SD_Ptr	const PTR const unsigned char [3] size(1) Largest target is 30
;!		 -> sd000(CODE[4]), sd001(CODE[20]), sd002(CODE[30]), 
;!
;!    USBConfigureEndpoint@handle	PTR volatile struct __BDT size(2) Largest target is 48
;!		 -> BDT(ABS[48]), 
;!
;!    USBEnableEndpoint@p	PTR unsigned char  size(2) Largest target is 1
;!		 -> UEP0(BIGSFR[1]), 
;!
;!    USBStdFeatureReqHandler@p	PTR struct __BDT size(2) Largest target is 2047
;!		 -> BDT(ABS[48]), RAM(DATA[2047]), NULL(NULL[0]), 
;!
;!    USBStdFeatureReqHandler@pUEP	PTR unsigned char  size(2) Largest target is 1
;!		 -> UEP0(BIGSFR[1]), 
;!
;!    USBStdGetStatusHandler@p	PTR struct __BDT size(2) Largest target is 2047
;!		 -> BDT(ABS[48]), RAM(DATA[2047]), NULL(NULL[0]), 
;!
;!    USBTransferOnePacket@data	PTR unsigned char  size(2) Largest target is 64
;!		 -> cdc_data_rx(ABS[64]), cdc_data_tx(ABS[64]), NULL(NULL[0]), 
;!
;!    USBTransferOnePacket@handle	PTR volatile struct __BDT size(2) Largest target is 2047
;!		 -> BDT(ABS[48]), RAM(DATA[2047]), NULL(NULL[0]), 
;!
;!    USER_USB_CALLBACK_EVENT_HANDLER@pdata	PTR void  size(2) Largest target is 2047
;!		 -> BDT(ABS[48]), RAM(DATA[2047]), USBActiveConfiguration(COMRAM[1]), USTATcopy(COMRAM[1]), 
;!		 -> NULL(NULL[0]), 
;!


;!
;!Critical Paths under _main in COMRAM
;!
;!    None.
;!
;!Critical Paths under _mainISR in COMRAM
;!
;!    _processUSBTasks->_USBDeviceTasks
;!    _USBDeviceTasks->_USBCtrlEPService
;!    i2_USBDeviceInit->i2_memset
;!    _USBWakeFromSuspend->_USER_USB_CALLBACK_EVENT_HANDLER
;!    _USBSuspend->_USER_USB_CALLBACK_EVENT_HANDLER
;!    _USBCtrlTrfSetupHandler->_USBCheckStdRequest
;!    _USBCtrlEPAllowDataStage->_USBCtrlTrfTxService
;!    _USBCheckStdRequest->_USBStdFeatureReqHandler
;!    _USBStdSetCfgHandler->_USER_USB_CALLBACK_EVENT_HANDLER
;!    _USBStdFeatureReqHandler->_USER_USB_CALLBACK_EVENT_HANDLER
;!    _CDCInitEP->_USBEnableEndpoint
;!    _USBEnableEndpoint->_USBConfigureEndpoint
;!    _USBCtrlTrfOutHandler->_USBCtrlTrfRxService
;!    _USBCtrlTrfInHandler->_USBCtrlTrfTxService
;!
;!Critical Paths under _main in BANK0
;!
;!    _main->_handleFrame
;!    _serviceTx->_putUSBUSART
;!    _proto_parse_byte->_proto_crc16
;!    _initUSBLib->_USBDeviceInit
;!    _USBDeviceInit->_memset
;!    _handleFrame->_sendError
;!    _sendError->_queueFrame
;!    _sendDone->_queueFrame
;!    _sendAck->_queueFrame
;!    _queueFrame->_proto_build_frame
;!    _proto_build_frame->_proto_crc16
;!    _getsUSBUSART->_USBTransferOnePacket
;!    _CDCTxService->_USBTransferOnePacket
;!
;!Critical Paths under _mainISR in BANK0
;!
;!    None.
;!
;!Critical Paths under _main in BANK1
;!
;!    None.
;!
;!Critical Paths under _mainISR in BANK1
;!
;!    None.
;!
;!Critical Paths under _main in BANK2
;!
;!    None.
;!
;!Critical Paths under _mainISR in BANK2
;!
;!    None.
;!
;!Critical Paths under _main in BANK3
;!
;!    None.
;!
;!Critical Paths under _mainISR in BANK3
;!
;!    None.
;!
;!Critical Paths under _main in BANK4hh
;!
;!    None.
;!
;!Critical Paths under _mainISR in BANK4hh
;!
;!    None.
;!
;!Critical Paths under _main in BANK4hl
;!
;!    None.
;!
;!Critical Paths under _mainISR in BANK4hl
;!
;!    None.
;!
;!Critical Paths under _main in BANK5h
;!
;!    None.
;!
;!Critical Paths under _mainISR in BANK5h
;!
;!    None.
;!
;!Critical Paths under _main in BANK6
;!
;!    None.
;!
;!Critical Paths under _mainISR in BANK6
;!
;!    None.
;!
;!Critical Paths under _main in BANK7
;!
;!    None.
;!
;!Critical Paths under _mainISR in BANK7
;!
;!    None.

;;
;;Main: autosize = 0, tempsize = 4, incstack = 0, save=0
;;

;!
;!Call Graph Tables:
;!
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (0) _main                                                98    98      0   16037
;!                                             43 BANK0      4     4      0
;!                                              0 BANK1     94    94      0
;!                       _CDCTxService
;!                       _getsUSBUSART
;!                        _handleFrame
;!                         _initUSBLib
;!                         _isUSBReady
;!                   _proto_parse_byte
;!                  _proto_parser_init
;!                         _queueFrame
;!                          _serviceTx
;!                         _timer1Init
;! ---------------------------------------------------------------------------------
;! (1) _timer1Init                                           0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _serviceTx                                            0     0      0      68
;!                        _putUSBUSART
;! ---------------------------------------------------------------------------------
;! (2) _putUSBUSART                                          3     0      3      68
;!                                              0 BANK0      3     0      3
;! ---------------------------------------------------------------------------------
;! (1) _proto_parser_init                                    2     0      2     180
;!                                              0 BANK0      2     0      2
;! ---------------------------------------------------------------------------------
;! (1) _proto_parse_byte                                    15    10      5    2836
;!                                             10 BANK0     15    10      5
;!                        _proto_crc16
;! ---------------------------------------------------------------------------------
;! (1) _isUSBReady                                           2     2      0      37
;!                                              0 BANK0      2     2      0
;! ---------------------------------------------------------------------------------
;! (1) _initUSBLib                                           0     0      0     437
;!                    _USBDeviceAttach
;!                      _USBDeviceInit
;! ---------------------------------------------------------------------------------
;! (2) _USBDeviceInit                                        1     1      0     437
;!                                              8 BANK0      1     1      0
;!                             _memset
;! ---------------------------------------------------------------------------------
;! (3) _memset                                               8     2      6     146
;!                                              0 BANK0      8     2      6
;! ---------------------------------------------------------------------------------
;! (2) _USBDeviceAttach                                      0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _handleFrame                                          5     3      2    7365
;!                                             38 BANK0      5     3      2
;!                            _sendAck
;!                           _sendDone
;!                          _sendError
;! ---------------------------------------------------------------------------------
;! (2) _sendError                                            6     2      4    2383
;!                                             32 BANK0      6     2      4
;!                         _queueFrame
;! ---------------------------------------------------------------------------------
;! (2) _sendDone                                             3     0      3    2215
;!                                             32 BANK0      3     0      3
;!                         _queueFrame
;! ---------------------------------------------------------------------------------
;! (2) _sendAck                                              2     0      2    2161
;!                                             32 BANK0      2     0      2
;!                         _queueFrame
;! ---------------------------------------------------------------------------------
;! (3) _queueFrame                                           8     2      6    2113
;!                                             24 BANK0      8     2      6
;!                  _proto_build_frame
;! ---------------------------------------------------------------------------------
;! (4) _proto_build_frame                                   14     5      9    1624
;!                                             10 BANK0     14     5      9
;!                        _proto_crc16
;! ---------------------------------------------------------------------------------
;! (5) _proto_crc16                                         10     7      3     346
;!                                              0 BANK0     10     7      3
;! ---------------------------------------------------------------------------------
;! (1) _getsUSBUSART                                         4     1      3     767
;!                                             11 BANK0      4     1      3
;!               _USBTransferOnePacket
;! ---------------------------------------------------------------------------------
;! (1) _CDCTxService                                         2     2      0     866
;!                                             11 BANK0      2     2      0
;!               _USBTransferOnePacket
;! ---------------------------------------------------------------------------------
;! (2) _USBTransferOnePacket                                11     7      4     665
;!                                              0 BANK0     11     7      4
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 5
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (6) _mainISR                                             10    10      0    7810
;!                                             32 COMRAM    10    10      0
;!                    _processUSBTasks
;! ---------------------------------------------------------------------------------
;! (7) _processUSBTasks                                      0     0      0    7810
;!                     _USBDeviceTasks
;! ---------------------------------------------------------------------------------
;! (8) _USBDeviceTasks                                       1     1      0    7810
;!                                             31 COMRAM     1     1      0
;!          _USBCtrlEPAllowStatusStage
;!                   _USBCtrlEPService
;!      _USBIncrement1msInternalTimers
;!                    _USBStallHandler
;!                         _USBSuspend
;!                 _USBWakeFromSuspend
;!    _USER_USB_CALLBACK_EVENT_HANDLER
;!                    i2_USBDeviceInit
;! ---------------------------------------------------------------------------------
;! (9) i2_USBDeviceInit                                      1     1      0     310
;!                                              8 COMRAM     1     1      0
;!                           i2_memset
;! ---------------------------------------------------------------------------------
;! (9) _USBWakeFromSuspend                                   0     0      0     896
;!    _USER_USB_CALLBACK_EVENT_HANDLER
;! ---------------------------------------------------------------------------------
;! (9) _USBSuspend                                           0     0      0     896
;!    _USER_USB_CALLBACK_EVENT_HANDLER
;! ---------------------------------------------------------------------------------
;! (9) _USBStallHandler                                      1     1      0       0
;!                                              0 COMRAM     1     1      0
;! ---------------------------------------------------------------------------------
;! (9) _USBIncrement1msInternalTimers                        0     0      0       0
;! ---------------------------------------------------------------------------------
;! (9) _USBCtrlEPService                                     1     1      0    4766
;!                                             30 COMRAM     1     1      0
;!                _USBCtrlTrfInHandler
;!               _USBCtrlTrfOutHandler
;!             _USBCtrlTrfSetupHandler
;!                             _memcpy
;! ---------------------------------------------------------------------------------
;! (10) _memcpy                                             11     5      6     146
;!                                              0 COMRAM    11     5      6
;! ---------------------------------------------------------------------------------
;! (10) _USBCtrlTrfSetupHandler                              0     0      0    4391
;!                 _USBCheckStdRequest
;!           _USBCtrlEPServiceComplete
;!    _USER_USB_CALLBACK_EVENT_HANDLER
;! ---------------------------------------------------------------------------------
;! (11) _USBCtrlEPServiceComplete                            0     0      0      92
;!            _USBCtrlEPAllowDataStage
;!          _USBCtrlEPAllowStatusStage
;! ---------------------------------------------------------------------------------
;! (12) _USBCtrlEPAllowDataStage                             0     0      0      92
;!                _USBCtrlTrfTxService
;! ---------------------------------------------------------------------------------
;! (11) _USBCheckStdRequest                                  1     1      0    3403
;!                                             29 COMRAM     1     1      0
;!            _USBStdFeatureReqHandler
;!                _USBStdGetDscHandler
;!             _USBStdGetStatusHandler
;!                _USBStdSetCfgHandler
;!    _USER_USB_CALLBACK_EVENT_HANDLER
;! ---------------------------------------------------------------------------------
;! (12) _USBStdSetCfgHandler                                 1     1      0    1094
;!                                             22 COMRAM     1     1      0
;!    _USER_USB_CALLBACK_EVENT_HANDLER
;!                           i2_memset
;! ---------------------------------------------------------------------------------
;! (13) i2_memset                                            8     2      6     108
;!                                              0 COMRAM     8     2      6
;! ---------------------------------------------------------------------------------
;! (12) _USBStdGetStatusHandler                              2     2      0      46
;!                                              0 COMRAM     2     2      0
;! ---------------------------------------------------------------------------------
;! (12) _USBStdGetDscHandler                                 2     2      0       0
;!                                              0 COMRAM     2     2      0
;! ---------------------------------------------------------------------------------
;! (12) _USBStdFeatureReqHandler                             7     7      0    1367
;!                                             22 COMRAM     7     7      0
;!    _USER_USB_CALLBACK_EVENT_HANDLER
;! ---------------------------------------------------------------------------------
;! (13) _USER_USB_CALLBACK_EVENT_HANDLER                     8     2      6     896
;!                                             14 COMRAM     8     2      6
;!                          _CDCInitEP
;!                 _USBCheckCDCRequest
;! ---------------------------------------------------------------------------------
;! (14) _USBCheckCDCRequest                                  0     0      0       0
;! ---------------------------------------------------------------------------------
;! (14) _CDCInitEP                                           0     0      0     844
;!                  _USBEnableEndpoint
;!             i2_USBTransferOnePacket
;! ---------------------------------------------------------------------------------
;! (15) i2_USBTransferOnePacket                             11     7      4     421
;!                                              0 COMRAM    11     7      4
;! ---------------------------------------------------------------------------------
;! (15) _USBEnableEndpoint                                   4     3      1     423
;!                                             10 COMRAM     4     3      1
;!               _USBConfigureEndpoint
;! ---------------------------------------------------------------------------------
;! (16) _USBConfigureEndpoint                               10     9      1     245
;!                                              0 COMRAM    10     9      1
;! ---------------------------------------------------------------------------------
;! (10) _USBCtrlTrfOutHandler                                0     0      0     114
;!                _USBCtrlTrfRxService
;! ---------------------------------------------------------------------------------
;! (11) _USBCtrlTrfRxService                                 2     2      0     114
;!                                              0 COMRAM     2     2      0
;!          _USBCtrlEPAllowStatusStage
;! ---------------------------------------------------------------------------------
;! (12) _USBCtrlEPAllowStatusStage                           0     0      0       0
;! ---------------------------------------------------------------------------------
;! (10) _USBCtrlTrfInHandler                                 1     1      0     115
;!                                              1 COMRAM     1     1      0
;!                _USBCtrlTrfTxService
;! ---------------------------------------------------------------------------------
;! (13) _USBCtrlTrfTxService                                 1     1      0      92
;!                                              0 COMRAM     1     1      0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 16
;! ---------------------------------------------------------------------------------
;!
;! Call Graph Graphs:
;!
;! _main (ROOT)
;!   _CDCTxService
;!     _USBTransferOnePacket
;!   _getsUSBUSART
;!     _USBTransferOnePacket
;!   _handleFrame
;!     _sendAck
;!       _queueFrame
;!         _proto_build_frame
;!           _proto_crc16
;!     _sendDone
;!       _queueFrame
;!     _sendError
;!       _queueFrame
;!   _initUSBLib
;!     _USBDeviceAttach
;!     _USBDeviceInit
;!       _memset
;!   _isUSBReady
;!   _proto_parse_byte
;!     _proto_crc16
;!   _proto_parser_init
;!   _queueFrame
;!   _serviceTx
;!     _putUSBUSART
;!   _timer1Init
;!
;! _mainISR (ROOT)
;!   _processUSBTasks
;!     _USBDeviceTasks
;!       _USBCtrlEPAllowStatusStage
;!       _USBCtrlEPService
;!         _USBCtrlTrfInHandler
;!           _USBCtrlTrfTxService
;!         _USBCtrlTrfOutHandler
;!           _USBCtrlTrfRxService
;!             _USBCtrlEPAllowStatusStage
;!         _USBCtrlTrfSetupHandler
;!           _USBCheckStdRequest
;!             _USBStdFeatureReqHandler
;!               _USER_USB_CALLBACK_EVENT_HANDLER
;!                 _CDCInitEP
;!                   _USBEnableEndpoint
;!                     _USBConfigureEndpoint
;!                   i2_USBTransferOnePacket
;!                 _USBCheckCDCRequest
;!             _USBStdGetDscHandler
;!             _USBStdGetStatusHandler
;!             _USBStdSetCfgHandler
;!               _USER_USB_CALLBACK_EVENT_HANDLER
;!               i2_memset
;!             _USER_USB_CALLBACK_EVENT_HANDLER
;!           _USBCtrlEPServiceComplete
;!             _USBCtrlEPAllowDataStage
;!               _USBCtrlTrfTxService
;!             _USBCtrlEPAllowStatusStage
;!           _USER_USB_CALLBACK_EVENT_HANDLER
;!         _memcpy
;!       _USBIncrement1msInternalTimers
;!       _USBStallHandler
;!       _USBSuspend
;!         _USER_USB_CALLBACK_EVENT_HANDLER
;!       _USBWakeFromSuspend
;!         _USER_USB_CALLBACK_EVENT_HANDLER
;!       _USER_USB_CALLBACK_EVENT_HANDLER
;!       i2_USBDeviceInit
;!         i2_memset
;!

;!Address spaces:

;!Name               Size   Autos  Total    Usage
;!BIGRAMl           1023      0       0      0.0%
;!BIGRAMhhh          640      0       0      0.0%
;!BITBANK7           256      0       0      0.0%
;!BANK7              256      0       0      0.0%
;!BITBANK6           256      0       0      0.0%
;!BANK6              256      0       0      0.0%
;!BITBANK3           256      0       0      0.0%
;!BANK3              256      0       0      0.0%
;!BITBANK2           256      0       0      0.0%
;!BANK2              256      0     168     65.6%
;!BITBANK1           256      0       0      0.0%
;!BANK1              256     94     197     77.0%
;!BITBANK0           160      0       0      0.0%
;!BANK0              160     47      77     48.1%
;!BIGRAMhhl          144      0       0      0.0%
;!BANK4hh            144      0       0      0.0%
;!BITBANK4hh         144      0       0      0.0%
;!BITBIGSFRh         144      0       0      0.0%
;!BANK5h             128      0       0      0.0%
;!BITBANK5h          128      0       0      0.0%
;!BITCOMRAM           94      0       0      0.0%
;!COMRAM              94     42      85     90.4%
;!BIGRAMhl            24      0       0      0.0%
;!BANK4hl             24      0       0      0.0%
;!BITBANK4hl          24      0       0      0.0%
;!BITBIGSFRlll         8      0       0      0.0%
;!BITBIGSFRllh         3      0       0      0.0%
;!BITBIGSFRlh          1      0       0      0.0%
;!STACK                0      0       0      0.0%
;!DATA                 0      0     524      0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 118 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  hbData          1    2[BANK1 ] unsigned char [1]
;;  frame          38   14[BANK1 ] struct .
;;  now             4    8[BANK1 ] unsigned long 
;;  i               1   12[BANK1 ] unsigned char 
;;  numRead         1    0[BANK1 ] unsigned char 
;;  parser         42   52[BANK1 ] struct .
;;  lastHeartbea    4    3[BANK1 ] unsigned long 
;;  usbReady        1   13[BANK1 ] _Bool 
;;  hbSeq           1    7[BANK1 ] unsigned char 
;;  wasReady        1    1[BANK1 ] _Bool 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0      94       0       0       0       0       0       0       0
;;      Temps:          0       4       0       0       0       0       0       0       0       0
;;      Totals:         0       4      94       0       0       0       0       0       0       0
;;Total ram usage:       98 bytes
;; Hardware stack levels required when called: 16
;; This function calls:
;;		_CDCTxService
;;		_getsUSBUSART
;;		_handleFrame
;;		_initUSBLib
;;		_isUSBReady
;;		_proto_parse_byte
;;		_proto_parser_init
;;		_queueFrame
;;		_serviceTx
;;		_timer1Init
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	text0,class=CODE,space=0,reloc=2,group=0
	file	"main.c"
	line	118
global __ptext0
__ptext0:
psect	text0
	file	"main.c"
	line	118
	
_main:
;incstack = 0
	callstack 15
	line	121
	
l5575:
	movlb	1	; () banked
	clrf	((main@wasReady))&0ffh
	line	122
	clrf	((main@hbSeq))&0ffh
	line	123
	
l5577:; BSR set to: 1

	movlw	low(0)
	movwf	((main@lastHeartbeatMs))&0ffh
	movlw	high(0)
	movwf	((main@lastHeartbeatMs+1))&0ffh
	movlw	low highword(0)
	movwf	((main@lastHeartbeatMs+2))&0ffh
	movlw	high highword(0)
	movwf	((main@lastHeartbeatMs+3))&0ffh
	line	125
	
l5579:; BSR set to: 1

	call	_initUSBLib	;wreg free
	line	126
	
l5581:
	call	_timer1Init	;wreg free
	line	127
	
l5583:
		movlw	low(main@parser)
	movlb	0	; () banked
	movwf	((proto_parser_init@parser))&0ffh
	movlw	high(main@parser)
	movwf	((proto_parser_init@parser+1))&0ffh

	call	_proto_parser_init	;wreg free
	line	130
	
l5585:
	call	_isUSBReady	;wreg free
	iorlw	0
	btfss	status,2
	goto	u4771
	goto	u4770
u4771:
	movlw	1
	goto	u4780
u4770:
	movlw	0
u4780:
	movlb	1	; () banked
	movwf	((main@usbReady))&0ffh
	line	132
	
l5587:; BSR set to: 1

	movf	((main@wasReady))&0ffh,w
xorwf	((main@usbReady))&0ffh,w
	btfsc	status,2
	goto	u4791
	goto	u4790

u4791:
	goto	l5599
u4790:
	line	133
	
l5589:; BSR set to: 1

		movlw	low(main@parser)
	movlb	0	; () banked
	movwf	((proto_parser_init@parser))&0ffh
	movlw	high(main@parser)
	movwf	((proto_parser_init@parser+1))&0ffh

	call	_proto_parser_init	;wreg free
	line	134
	
l5591:
	movlb	1	; () banked
	movf	((main@usbReady))&0ffh,w
	btfsc	status,2
	goto	u4801
	goto	u4800
u4801:
	goto	l5597
u4800:
	line	136
	
l5593:; BSR set to: 1

	movlw	048h
	movlb	0	; () banked
	addwf	((_systemMs))&0ffh,w	;volatile
	movlb	1	; () banked
	movwf	((main@lastHeartbeatMs))&0ffh
	movlw	0F4h
	movlb	0	; () banked
	addwfc	((_systemMs+1))&0ffh,w	;volatile
	movlb	1	; () banked
	movwf	1+((main@lastHeartbeatMs))&0ffh
	
	movlw	0FFh
	movlb	0	; () banked
	addwfc	((_systemMs+2))&0ffh,w	;volatile
	movlb	1	; () banked
	movwf	2+((main@lastHeartbeatMs))&0ffh
	
	movlw	0FFh
	movlb	0	; () banked
	addwfc	((_systemMs+3))&0ffh,w	;volatile
	movlb	1	; () banked
	movwf	3+((main@lastHeartbeatMs))&0ffh
	line	137
	
l5595:; BSR set to: 1

	clrf	((main@hbSeq))&0ffh
	line	139
	
l5597:; BSR set to: 1

	movff	(main@usbReady),(main@wasReady)
	line	142
	
l5599:; BSR set to: 1

	movf	((main@usbReady))&0ffh,w
	btfsc	status,2
	goto	u4811
	goto	u4810
u4811:
	goto	l5623
u4810:
	line	143
	
l5601:; BSR set to: 1

		movlw	low(_readBuffer)
	movlb	0	; () banked
	movwf	((getsUSBUSART@buffer))&0ffh
	movlw	high(_readBuffer)
	movwf	((getsUSBUSART@buffer+1))&0ffh

	movlw	low(040h)
	movwf	((getsUSBUSART@len))&0ffh
	call	_getsUSBUSART	;wreg free
	movlb	1	; () banked
	movwf	((main@numRead))&0ffh
	line	145
	
l5603:; BSR set to: 1

	clrf	((main@i))&0ffh
	goto	l5611
	line	147
	
l5605:; BSR set to: 1

		movlw	low(main@parser)
	movlb	0	; () banked
	movwf	((proto_parse_byte@parser))&0ffh
	movlw	high(main@parser)
	movwf	((proto_parse_byte@parser+1))&0ffh

	movlw	low(_readBuffer)
	movlb	1	; () banked
	addwf	((main@i))&0ffh,w
	movwf	c:fsr2l
	clrf	1+c:fsr2l
	movlw	high(_readBuffer)
	addwfc	1+c:fsr2l
	movf	indf2,w
	movlb	0	; () banked
	movwf	((proto_parse_byte@byte))&0ffh
		movlw	low(main@frame)
	movwf	((proto_parse_byte@out))&0ffh
	movlw	high(main@frame)
	movwf	((proto_parse_byte@out+1))&0ffh

	call	_proto_parse_byte	;wreg free
	iorlw	0
	btfsc	status,2
	goto	u4821
	goto	u4820
u4821:
	goto	l5609
u4820:
	line	148
	
l5607:
		movlw	low(main@frame)
	movlb	0	; () banked
	movwf	((handleFrame@frame))&0ffh
	movlw	high(main@frame)
	movwf	((handleFrame@frame+1))&0ffh

	call	_handleFrame	;wreg free
	line	145
	
l5609:
	movlb	1	; () banked
	incf	((main@i))&0ffh
	
l5611:; BSR set to: 1

		movf	((main@numRead))&0ffh,w
	subwf	((main@i))&0ffh,w
	btfss	status,0
	goto	u4831
	goto	u4830

u4831:
	goto	l5605
u4830:
	
l94:; BSR set to: 1

	line	153
	movff	(_systemMs),(main@now)	;volatile
	movff	(_systemMs+1),(main@now+1)	;volatile
	movff	(_systemMs+2),(main@now+2)	;volatile
	movff	(_systemMs+3),(main@now+3)	;volatile
	line	154
	
l5613:; BSR set to: 1

	movf	((main@lastHeartbeatMs))&0ffh,w
	subwf	((main@now))&0ffh,w
	movlb	0	; () banked
	movwf	(??_main+0)&0ffh
	movlb	1	; () banked
	movf	((main@lastHeartbeatMs+1))&0ffh,w
	subwfb	((main@now+1))&0ffh,w
	movlb	0	; () banked
	movwf	1+(??_main+0)&0ffh
	
	movlb	1	; () banked
	movf	((main@lastHeartbeatMs+2))&0ffh,w
	subwfb	((main@now+2))&0ffh,w
	movlb	0	; () banked
	movwf	2+(??_main+0)&0ffh
	
	movlb	1	; () banked
	movf	((main@lastHeartbeatMs+3))&0ffh,w
	subwfb	((main@now+3))&0ffh,w
	movlb	0	; () banked
	movwf	3+(??_main+0)&0ffh
		movf	(??_main+0+3)&0ffh,w
	iorwf	(??_main+0+2)&0ffh,w
	bnz	u4840
	movlw	184
	subwf	 (??_main+0)&0ffh,w
	movlw	11
	subwfb	(??_main+0+1)&0ffh,w
	btfss	status,0
	goto	u4841
	goto	u4840

u4841:
	goto	l5623
u4840:
	line	156
	
l5615:; BSR set to: 0

	movlw	low(01h)
	movlb	1	; () banked
	movwf	((main@hbData))&0ffh
	line	157
	
l5617:; BSR set to: 1

	movlw	low(01h)
	movlb	0	; () banked
	movwf	((queueFrame@type))&0ffh
	movlw	low(0)
	movwf	((queueFrame@flags))&0ffh
	movff	(main@hbSeq),(queueFrame@seq)
		movlw	low(main@hbData)
	movwf	((queueFrame@data))&0ffh
	movlw	high(main@hbData)
	movwf	((queueFrame@data+1))&0ffh

	movlw	low(01h)
	movwf	((queueFrame@len))&0ffh
	movlw	(01h)&0ffh
	
	call	_queueFrame
	iorlw	0
	btfsc	status,2
	goto	u4851
	goto	u4850
u4851:
	goto	l5623
u4850:
	line	159
	
l5619:
	movlb	1	; () banked
	incf	((main@hbSeq))&0ffh
	line	160
	
l5621:; BSR set to: 1

	movff	(main@now),(main@lastHeartbeatMs)
	movff	(main@now+1),(main@lastHeartbeatMs+1)
	movff	(main@now+2),(main@lastHeartbeatMs+2)
	movff	(main@now+3),(main@lastHeartbeatMs+3)
	line	166
	
l5623:
	call	_serviceTx	;wreg free
	line	167
	
l5625:
	call	_CDCTxService	;wreg free
	goto	l5585
	global	start
	goto	start
	callstack 0
	line	169
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_timer1Init

;; *************** function _timer1Init *****************
;; Defined at:
;;		line 32 in file "main.c"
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
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 11
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,class=CODE,space=0,reloc=2,group=0
	line	32
global __ptext1
__ptext1:
psect	text1
	file	"main.c"
	line	32
	
_timer1Init:
;incstack = 0
	callstack 19
	line	33
	
l4949:
	clrf	((c:4045))^0f00h,c	;volatile
	line	34
	bsf	((c:4045))^0f00h,c,7	;volatile
	line	35
	
l4951:
	movlw	(03h & ((1<<2)-1))<<4
	iorwf	((c:4045))^0f00h,c	;volatile
	line	36
	movlw	low(0FAh)
	movwf	((c:4047))^0f00h,c	;volatile
	line	37
	movlw	low(024h)
	movwf	((c:4046))^0f00h,c	;volatile
	line	38
	
l4953:
	bcf	((c:3998))^0f00h,c,0	;volatile
	line	39
	
l4955:
	bsf	((c:3997))^0f00h,c,0	;volatile
	line	40
	
l4957:
	bsf	((c:3999))^0f00h,c,0	;volatile
	line	41
	
l4959:
	bsf	((c:4045))^0f00h,c,0	;volatile
	line	42
	
l53:
	return	;funcret
	callstack 0
GLOBAL	__end_of_timer1Init
	__end_of_timer1Init:
	signat	_timer1Init,89
	global	_serviceTx

;; *************** function _serviceTx *****************
;; Defined at:
;;		line 59 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 12
;; This function calls:
;;		_putUSBUSART
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text2,class=CODE,space=0,reloc=2,group=0
	line	59
global __ptext2
__ptext2:
psect	text2
	file	"main.c"
	line	59
	
_serviceTx:
;incstack = 0
	callstack 18
	line	60
	
l4961:
	movlb	0	; () banked
	movf	((_txBusy))&0ffh,w
	btfsc	status,2
	goto	u4041
	goto	u4040
u4041:
	goto	l4973
u4040:
	line	61
	
l4963:; BSR set to: 0

	movf	((c:_cdc_trf_state))^00h,c,w
	btfss	status,2
	goto	u4051
	goto	u4050
u4051:
	goto	l63
u4050:
	line	62
	
l4965:; BSR set to: 0

	clrf	((_txBusy))&0ffh
	line	63
	
l4967:; BSR set to: 0

	incf	((c:_txHead))^00h,c,w
	andlw	low(03h)
	movwf	((c:_txHead))^00h,c
	line	64
	
l4969:; BSR set to: 0

	decf	((_txCount))&0ffh
	goto	l63
	line	69
	
l4973:; BSR set to: 0

	movf	((_txCount))&0ffh,w
	btfsc	status,2
	goto	u4061
	goto	u4060
u4061:
	goto	l63
u4060:
	
l4975:; BSR set to: 0

	movf	((c:_cdc_trf_state))^00h,c,w
	btfss	status,2
	goto	u4071
	goto	u4070
u4071:
	goto	l63
u4070:
	line	70
	
l4977:; BSR set to: 0

	movf	((c:_txHead))^00h,c,w
	mullw	02Ah
	movlw	low(_txQueue)
	addwf	(prodl)^0f00h,c,w
	movwf	((putUSBUSART@data))&0ffh
	movlw	high(_txQueue)
	addwfc	prod+1,w
	movwf	1+((putUSBUSART@data))&0ffh
	movlw	low(_txQueueLen)
	addwf	((c:_txHead))^00h,c,w
	movwf	c:fsr2l
	clrf	1+c:fsr2l
	movlw	high(_txQueueLen)
	addwfc	1+c:fsr2l
	movf	indf2,w
	movwf	((putUSBUSART@length))&0ffh
	call	_putUSBUSART	;wreg free
	line	71
	
l4979:
	movlw	low(01h)
	movlb	0	; () banked
	movwf	((_txBusy))&0ffh
	line	73
	
l63:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_serviceTx
	__end_of_serviceTx:
	signat	_serviceTx,89
	global	_putUSBUSART

;; *************** function _putUSBUSART *****************
;; Defined at:
;;		line 556 in file "usb_device_cdc.c"
;; Parameters:    Size  Location     Type
;;  data            2    0[BANK0 ] PTR unsigned char 
;;		 -> txQueue(168), 
;;  length          1    2[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       3       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       3       0       0       0       0       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 11
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_serviceTx
;; This function uses a non-reentrant model
;;
psect	text3,class=CODE,space=0,reloc=2,group=0
	file	"usb_device_cdc.c"
	line	556
global __ptext3
__ptext3:
psect	text3
	file	"usb_device_cdc.c"
	line	556
	
_putUSBUSART:; BSR set to: 0

;incstack = 0
	callstack 18
	line	581
	
l4809:
	bcf	((c:4000))^0f00h,c,5	;volatile
	line	582
	
l4811:
	movf	((c:_cdc_trf_state))^00h,c,w
	btfss	status,2
	goto	u3951
	goto	u3950
u3951:
	goto	l4821
u3950:
	line	584
	
l4813:
		movff	(putUSBUSART@data),(_pCDCSrc)
	movff	(putUSBUSART@data+1),(_pCDCSrc+1)

	
l4815:
	movff	(putUSBUSART@length),(c:_cdc_tx_len)
	
l4817:
	movlw	low(01h)
	movlb	0	; () banked
	movwf	((_cdc_mem_type))&0ffh
	
l4819:; BSR set to: 0

	movlw	low(01h)
	movwf	((c:_cdc_trf_state))^00h,c
	line	586
	
l4821:
	bsf	((c:4000))^0f00h,c,5	;volatile
	line	587
	
l674:
	return	;funcret
	callstack 0
GLOBAL	__end_of_putUSBUSART
	__end_of_putUSBUSART:
	signat	_putUSBUSART,8313
	global	_proto_parser_init

;; *************** function _proto_parser_init *****************
;; Defined at:
;;		line 30 in file "protocol.c"
;; Parameters:    Size  Location     Type
;;  parser          2    0[BANK0 ] PTR struct .
;;		 -> main@parser(42), 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       2       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       2       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 11
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text4,class=CODE,space=0,reloc=2,group=0
	file	"protocol.c"
	line	30
global __ptext4
__ptext4:
psect	text4
	file	"protocol.c"
	line	30
	
_proto_parser_init:
;incstack = 0
	callstack 19
	line	31
	
l5455:
	movff	(proto_parser_init@parser),fsr2l
	movff	(proto_parser_init@parser+1),fsr2h
	clrf	indf2
	line	32
	
l5457:
	movlb	0	; () banked
	lfsr	2,01h
	movf	((proto_parser_init@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parser_init@parser+1))&0ffh,w
	addwfc	fsr2h
	clrf	indf2
	line	33
	
l5459:; BSR set to: 0

	lfsr	2,02h
	movf	((proto_parser_init@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parser_init@parser+1))&0ffh,w
	addwfc	fsr2h
	clrf	indf2
	line	34
	
l5461:; BSR set to: 0

	lfsr	2,03h
	movf	((proto_parser_init@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parser_init@parser+1))&0ffh,w
	addwfc	fsr2h
	clrf	indf2
	line	35
	
l118:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_proto_parser_init
	__end_of_proto_parser_init:
	signat	_proto_parser_init,4217
	global	_proto_parse_byte

;; *************** function _proto_parse_byte *****************
;; Defined at:
;;		line 37 in file "protocol.c"
;; Parameters:    Size  Location     Type
;;  parser          2   10[BANK0 ] PTR struct .
;;		 -> main@parser(42), 
;;  byte            1   12[BANK0 ] unsigned char 
;;  out             2   13[BANK0 ] PTR struct .
;;		 -> main@frame(38), 
;; Auto vars:     Size  Location     Type
;;  received        2   21[BANK0 ] unsigned short 
;;  expected        2   19[BANK0 ] unsigned short 
;;  i               1   24[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      _Bool 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       5       0       0       0       0       0       0       0       0
;;      Locals:         0       6       0       0       0       0       0       0       0       0
;;      Temps:          0       4       0       0       0       0       0       0       0       0
;;      Totals:         0      15       0       0       0       0       0       0       0       0
;;Total ram usage:       15 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 12
;; This function calls:
;;		_proto_crc16
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text5,class=CODE,space=0,reloc=2,group=0
	line	37
global __ptext5
__ptext5:
psect	text5
	file	"protocol.c"
	line	37
	
_proto_parse_byte:; BSR set to: 0

;incstack = 0
	callstack 18
	line	42
	
l5463:
	goto	l5573
	line	44
	
l5465:
		movlw	170
	movlb	0	; () banked
	xorwf	((proto_parse_byte@byte))&0ffh,w
	btfss	status,2
	goto	u4671
	goto	u4670

u4671:
	goto	l5469
u4670:
	
l5467:; BSR set to: 0

	movff	(proto_parse_byte@parser),fsr2l
	movff	(proto_parse_byte@parser+1),fsr2h
	movlw	low(01h)
	movwf	indf2
	line	45
	
l5469:
	movlw	(0)&0ffh
	goto	l124
	line	48
	
l5473:
		movlw	85
	movlb	0	; () banked
	xorwf	((proto_parse_byte@byte))&0ffh,w
	btfss	status,2
	goto	u4681
	goto	u4680

u4681:
	goto	l5479
u4680:
	line	49
	
l5475:; BSR set to: 0

	movff	(proto_parse_byte@parser),fsr2l
	movff	(proto_parse_byte@parser+1),fsr2h
	movlw	low(02h)
	movwf	indf2
	line	50
	
l5477:; BSR set to: 0

	lfsr	2,01h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	clrf	indf2
	line	51
	goto	l5469
	
l5479:; BSR set to: 0

		movlw	170
	xorwf	((proto_parse_byte@byte))&0ffh,w
	btfsc	status,2
	goto	u4691
	goto	u4690

u4691:
	goto	l5469
u4690:
	line	52
	
l5481:; BSR set to: 0

	movff	(proto_parse_byte@parser),fsr2l
	movff	(proto_parse_byte@parser+1),fsr2h
	clrf	indf2
	goto	l5469
	line	57
	
l5487:
	movlb	0	; () banked
	lfsr	2,01h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	movf	indf2,w
	movwf	(??_proto_parse_byte+0)&0ffh
	movf	((??_proto_parse_byte+0))&0ffh,w
	addwf	((proto_parse_byte@parser))&0ffh,w
	movwf	(??_proto_parse_byte+1)&0ffh
	movlw	0
	addwfc	((proto_parse_byte@parser+1))&0ffh,w
	movwf	(??_proto_parse_byte+1+1)&0ffh
	movlw	low(04h)
	addwf	(??_proto_parse_byte+1)&0ffh,w
	movwf	c:fsr2l
	movlw	high(04h)
	addwfc	(??_proto_parse_byte+1+1)&0ffh,w
	movwf	1+c:fsr2l
	movff	(proto_parse_byte@byte),indf2

	lfsr	2,01h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	incf	indf2

	line	58
	lfsr	2,01h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
		movlw	06h-0
	cpfslt	indf2
	goto	u4701
	goto	u4700

u4701:
	goto	l5493
u4700:
	goto	l5469
	line	60
	
l5493:; BSR set to: 0

	lfsr	2,04h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	decf	postinc2,w
	btfsc	status,2
	goto	u4711
	goto	u4710

u4711:
	goto	l5501
u4710:
	line	61
	
l5495:; BSR set to: 0

	movff	(proto_parse_byte@parser),fsr2l
	movff	(proto_parse_byte@parser+1),fsr2h
	clrf	indf2
	goto	l5469
	line	64
	
l5501:; BSR set to: 0

	lfsr	2,09h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	lfsr	1,02h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr1l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr1h
	movff	indf2,indf1
	line	65
	
l5503:; BSR set to: 0

	lfsr	2,02h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
		movlw	021h-1
	cpfsgt	indf2
	goto	u4721
	goto	u4720

u4721:
	goto	l5511
u4720:
	line	66
	
l5505:; BSR set to: 0

	movff	(proto_parse_byte@parser),fsr2l
	movff	(proto_parse_byte@parser+1),fsr2h
	clrf	indf2
	goto	l5469
	line	69
	
l5511:; BSR set to: 0

	lfsr	2,02h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	movf	indf2,w
	btfsc	status,2
	goto	u4731
	goto	u4730
u4731:
	goto	l5515
u4730:
	
l5513:; BSR set to: 0

	movlw	low(03h)
	movwf	((_proto_parse_byte$424))&0ffh
	goto	l5517
	
l5515:; BSR set to: 0

	movlw	low(04h)
	movwf	((_proto_parse_byte$424))&0ffh
	
l5517:; BSR set to: 0

	movff	(proto_parse_byte@parser),fsr2l
	movff	(proto_parse_byte@parser+1),fsr2h
	movff	(_proto_parse_byte$424),indf2

	goto	l5469
	line	73
	
l5523:
	movlb	0	; () banked
	lfsr	2,01h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	movf	indf2,w
	movwf	(??_proto_parse_byte+0)&0ffh
	movf	((??_proto_parse_byte+0))&0ffh,w
	addwf	((proto_parse_byte@parser))&0ffh,w
	movwf	(??_proto_parse_byte+1)&0ffh
	movlw	0
	addwfc	((proto_parse_byte@parser+1))&0ffh,w
	movwf	(??_proto_parse_byte+1+1)&0ffh
	movlw	low(04h)
	addwf	(??_proto_parse_byte+1)&0ffh,w
	movwf	c:fsr2l
	movlw	high(04h)
	addwfc	(??_proto_parse_byte+1+1)&0ffh,w
	movwf	1+c:fsr2l
	movff	(proto_parse_byte@byte),indf2

	lfsr	2,01h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	incf	indf2

	line	74
	lfsr	2,02h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	movf	indf2,w
	movwf	(??_proto_parse_byte+0)&0ffh
	movlw	06h
	addwf	((??_proto_parse_byte+0))&0ffh
	lfsr	2,01h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
		movf	((??_proto_parse_byte+0))&0ffh,w
	subwf	postinc2,w
	btfss	status,0
	goto	u4741
	goto	u4740

u4741:
	goto	l5469
u4740:
	line	75
	
l5525:; BSR set to: 0

	movff	(proto_parse_byte@parser),fsr2l
	movff	(proto_parse_byte@parser+1),fsr2h
	movlw	low(04h)
	movwf	indf2
	goto	l5469
	line	80
	
l5531:
	movlb	0	; () banked
	lfsr	2,03h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	movff	(proto_parse_byte@byte),indf2

	line	81
	
l5533:; BSR set to: 0

	movff	(proto_parse_byte@parser),fsr2l
	movff	(proto_parse_byte@parser+1),fsr2h
	movlw	low(05h)
	movwf	indf2
	goto	l5469
	line	85
	
l5539:
	movlw	low(04h)
	movlb	0	; () banked
	addwf	((proto_parse_byte@parser))&0ffh,w
	movwf	((proto_crc16@data))&0ffh
	movlw	high(04h)
	addwfc	((proto_parse_byte@parser+1))&0ffh,w
	movwf	1+((proto_crc16@data))&0ffh
	lfsr	2,02h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	movf	indf2,w
	addlw	low(06h)
	movwf	((proto_crc16@len))&0ffh
	call	_proto_crc16	;wreg free
	movff	0+?_proto_crc16,(proto_parse_byte@expected)
	movff	1+?_proto_crc16,(proto_parse_byte@expected+1)
	line	86
	
l5541:
	movlb	0	; () banked
	lfsr	2,03h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	movf	indf2,w
	movwf	(??_proto_parse_byte+0)&0ffh
	movf	((proto_parse_byte@byte))&0ffh,w
	movwf	(??_proto_parse_byte+1)&0ffh
	movf	((??_proto_parse_byte+0))&0ffh,w
	movwf	((proto_parse_byte@received))&0ffh
	movff	??_proto_parse_byte+1,((proto_parse_byte@received+1))
	line	87
	
l5543:; BSR set to: 0

	movff	(proto_parse_byte@parser),fsr2l
	movff	(proto_parse_byte@parser+1),fsr2h
	clrf	indf2
	line	88
	
l5545:; BSR set to: 0

	movf	((proto_parse_byte@received))&0ffh,w
xorwf	((proto_parse_byte@expected))&0ffh,w
	bnz	u4750
movf	((proto_parse_byte@received+1))&0ffh,w
xorwf	((proto_parse_byte@expected+1))&0ffh,w
	btfsc	status,2
	goto	u4751
	goto	u4750

u4751:
	goto	l5551
u4750:
	goto	l5469
	line	90
	
l5551:; BSR set to: 0

	lfsr	2,04h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	movff	(proto_parse_byte@out),fsr1l
	movff	(proto_parse_byte@out+1),fsr1h
	movff	indf2,indf1
	line	91
	lfsr	2,05h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	lfsr	1,01h
	movf	((proto_parse_byte@out))&0ffh,w
	addwf	fsr1l
	movf	((proto_parse_byte@out+1))&0ffh,w
	addwfc	fsr1h
	movff	indf2,indf1
	line	92
	lfsr	2,06h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	lfsr	1,02h
	movf	((proto_parse_byte@out))&0ffh,w
	addwf	fsr1l
	movf	((proto_parse_byte@out+1))&0ffh,w
	addwfc	fsr1h
	movff	indf2,indf1
	line	93
	lfsr	2,07h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	lfsr	1,03h
	movf	((proto_parse_byte@out))&0ffh,w
	addwf	fsr1l
	movf	((proto_parse_byte@out+1))&0ffh,w
	addwfc	fsr1h
	movff	indf2,indf1
	line	94
	lfsr	2,08h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	lfsr	1,04h
	movf	((proto_parse_byte@out))&0ffh,w
	addwf	fsr1l
	movf	((proto_parse_byte@out+1))&0ffh,w
	addwfc	fsr1h
	movff	indf2,indf1
	line	95
	lfsr	2,02h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
	lfsr	1,05h
	movf	((proto_parse_byte@out))&0ffh,w
	addwf	fsr1l
	movf	((proto_parse_byte@out+1))&0ffh,w
	addwfc	fsr1h
	movff	indf2,indf1
	line	96
	
l5553:; BSR set to: 0

	clrf	((proto_parse_byte@i))&0ffh
	goto	l5559
	line	97
	
l5555:; BSR set to: 0

	movf	((proto_parse_byte@i))&0ffh,w
	addwf	((proto_parse_byte@parser))&0ffh,w
	movwf	(??_proto_parse_byte+0)&0ffh
	movlw	0
	addwfc	((proto_parse_byte@parser+1))&0ffh,w
	movwf	(??_proto_parse_byte+0+1)&0ffh
	movlw	low(0Ah)
	addwf	(??_proto_parse_byte+0)&0ffh,w
	movwf	c:fsr2l
	movlw	high(0Ah)
	addwfc	(??_proto_parse_byte+0+1)&0ffh,w
	movwf	1+c:fsr2l
	movf	((proto_parse_byte@i))&0ffh,w
	addwf	((proto_parse_byte@out))&0ffh,w
	movwf	(??_proto_parse_byte+2)&0ffh
	movlw	0
	addwfc	((proto_parse_byte@out+1))&0ffh,w
	movwf	(??_proto_parse_byte+2+1)&0ffh
	movlw	low(06h)
	addwf	(??_proto_parse_byte+2)&0ffh,w
	movwf	c:fsr1l
	movlw	high(06h)
	addwfc	(??_proto_parse_byte+2+1)&0ffh,w
	movwf	1+c:fsr1l
	movff	indf2,indf1
	line	96
	
l5557:; BSR set to: 0

	incf	((proto_parse_byte@i))&0ffh
	
l5559:; BSR set to: 0

	lfsr	2,02h
	movf	((proto_parse_byte@parser))&0ffh,w
	addwf	fsr2l
	movf	((proto_parse_byte@parser+1))&0ffh,w
	addwfc	fsr2h
		movf	postinc2,w
	subwf	((proto_parse_byte@i))&0ffh,w
	btfss	status,0
	goto	u4761
	goto	u4760

u4761:
	goto	l5555
u4760:
	line	99
	
l5561:; BSR set to: 0

	movlw	(01h)&0ffh
	goto	l124
	line	102
	
l5565:
	movff	(proto_parse_byte@parser),fsr2l
	movff	(proto_parse_byte@parser+1),fsr2h
	clrf	indf2
	goto	l5469
	line	42
	
l5573:
	movff	(proto_parse_byte@parser),fsr2l
	movff	(proto_parse_byte@parser+1),fsr2h
	movf	indf2,w
	; Switch size 1, requested type "simple"
; Number of cases is 6, Range of values is 0 to 5
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           19    10 (average)
;	Chosen strategy is simple_byte

	xorlw	0^0	; case 0
	skipnz
	goto	l5465
	xorlw	1^0	; case 1
	skipnz
	goto	l5473
	xorlw	2^1	; case 2
	skipnz
	goto	l5487
	xorlw	3^2	; case 3
	skipnz
	goto	l5523
	xorlw	4^3	; case 4
	skipnz
	goto	l5531
	xorlw	5^4	; case 5
	skipnz
	goto	l5539
	goto	l5565

	line	105
	
l124:
	return	;funcret
	callstack 0
GLOBAL	__end_of_proto_parse_byte
	__end_of_proto_parse_byte:
	signat	_proto_parse_byte,12409
	global	_isUSBReady

;; *************** function _isUSBReady *****************
;; Defined at:
;;		line 30 in file "usb_cdc_lib.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       2       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       2       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 11
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text6,class=CODE,space=0,reloc=2,group=0
	file	"usb_cdc_lib.c"
	line	30
global __ptext6
__ptext6:
psect	text6
	file	"usb_cdc_lib.c"
	line	30
	
_isUSBReady:
;incstack = 0
	callstack 19
	line	32
	
l5027:
		movlw	020h-1
	cpfsgt	((c:_USBDeviceState))^00h,c	;volatile
	goto	u4161
	goto	u4160

u4161:
	goto	l5033
u4160:
	
l5029:
	btfsc	((c:3949))^0f00h,c,1	;volatile
	goto	u4171
	goto	u4170
u4171:
	goto	l5033
u4170:
	
l5031:
	movlw	high(0FFh)
	movlb	0	; () banked
	movwf	((_isUSBReady$623+1))&0ffh
	setf	((_isUSBReady$623))&0ffh
	goto	l183
	
l5033:
	movlb	0	; () banked
	clrf	((_isUSBReady$623+1))&0ffh
	movlw	low(0)
	movwf	((_isUSBReady$623))&0ffh
	
l183:; BSR set to: 0

	movf	((_isUSBReady$623))&0ffh,w
	line	33
	
l184:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_isUSBReady
	__end_of_isUSBReady:
	signat	_isUSBReady,89
	global	_initUSBLib

;; *************** function _initUSBLib *****************
;; Defined at:
;;		line 9 in file "usb_cdc_lib.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 13
;; This function calls:
;;		_USBDeviceAttach
;;		_USBDeviceInit
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text7,class=CODE,space=0,reloc=2,group=0
	line	9
global __ptext7
__ptext7:
psect	text7
	file	"usb_cdc_lib.c"
	line	9
	
_initUSBLib:; BSR set to: 0

;incstack = 0
	callstack 17
	line	12
	
l5013:
	bsf	((c:4082))^0f00h,c,7	;volatile
	line	13
	bsf	((c:4082))^0f00h,c,6	;volatile
	line	15
	
l5015:
	call	_USBDeviceInit	;wreg free
	line	16
	
l5017:
	call	_USBDeviceAttach	;wreg free
	line	17
	
l172:
	return	;funcret
	callstack 0
GLOBAL	__end_of_initUSBLib
	__end_of_initUSBLib:
	signat	_initUSBLib,89
	global	_USBDeviceInit

;; *************** function _USBDeviceInit *****************
;; Defined at:
;;		line 281 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1    8[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       1       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       1       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 12
;; This function calls:
;;		_memset
;; This function is called by:
;;		_initUSBLib
;; This function uses a non-reentrant model
;;
psect	text8,class=CODE,space=0,reloc=2,group=0
	file	"usb_device.c"
	line	281
global __ptext8
__ptext8:
psect	text8
	file	"usb_device.c"
	line	281
	
_USBDeviceInit:
;incstack = 0
	callstack 17
	line	285
	
l4831:
	bcf	((c:4000))^0f00h,c,5	;volatile
	line	292
	clrf	((c:3946))^0f00h,c	;volatile
	line	295
	clrf	((c:3944))^0f00h,c	;volatile
	line	298
	clrf	((c:3952))^0f00h,c	;volatile
	line	300
	
l4833:
		movlw	low(3953)
	movlb	0	; () banked
	movwf	((memset@dest))&0ffh
	movlw	high(3953)
	movwf	((memset@dest+1))&0ffh

	clrf	((memset@c+1))&0ffh
	movlw	low(0)
	movwf	((memset@c))&0ffh
	clrf	((memset@n+1))&0ffh
	movlw	low(02h)
	movwf	((memset@n))&0ffh
	call	_memset	;wreg free
	line	302
	
l4835:
	movlw	low(016h)
	movwf	((c:3951))^0f00h,c	;volatile
	
l4837:
	movlw	low(09Fh)
	movwf	((c:3947))^0f00h,c	;volatile
	
l4839:
	movlw	low(07Bh)
	movwf	((c:3945))^0f00h,c	;volatile
	line	311
	
l4841:
	movlb	0	; () banked
	clrf	((USBDeviceInit@i))&0ffh
	line	313
	
l4847:; BSR set to: 0

	movf	((USBDeviceInit@i))&0ffh,w
	mullw	04h
	movlw	low(1024)
	addwf	(prodl)^0f00h,c,w
	movwf	c:fsr2l
	movlw	high(1024)
	addwfc	prod+1,w
	movwf	1+c:fsr2l
	clrf	postinc2,c
	clrf	postinc2,c
	clrf	postinc2,c
	clrf	postdec2,c

	line	311
	
l4849:; BSR set to: 0

	incf	((USBDeviceInit@i))&0ffh
	
l4851:; BSR set to: 0

		movlw	0Ch-1
	cpfsgt	((USBDeviceInit@i))&0ffh
	goto	u3961
	goto	u3960

u3961:
	goto	l4847
u3960:
	
l334:; BSR set to: 0

	line	317
	bsf	((c:3949))^0f00h,c,6	;volatile
	line	320
	clrf	((c:3950))^0f00h,c	;volatile
	line	323
	bcf	((c:3949))^0f00h,c,4	;volatile
	line	326
	bcf	((c:3949))^0f00h,c,6	;volatile
	line	331
	
l4853:
	bcf	(0+(3/8)+(c:3944))^0f00h,c,(3)&7	;volatile
	line	333
	
l4855:
	clrf	(0+((c:_inPipes)+02h))^00h,c	;volatile
	line	334
	
l4857:
	clrf	(0+((c:_outPipes)+02h))^00h,c	;volatile
	line	335
	
l4859:
	clrf	(1+((c:_outPipes)+03h))^00h,c	;volatile
	movlw	low(0)
	movwf	(0+((c:_outPipes)+03h))^00h,c	;volatile
	line	336
	
l4861:
	btfsc	((c:3944))^0f00h,c,3	;volatile
	goto	u3971
	goto	u3970
u3971:
	goto	l4853
u3970:
	line	340
	
l4863:
	movlw	low(01h)
	movwf	((c:_USBStatusStageEnabledFlag1))^00h,c	;volatile
	line	341
	movlw	low(01h)
	movwf	((c:_USBStatusStageEnabledFlag2))^00h,c	;volatile
	line	343
	
l4865:
	clrf	((c:_USBDeferINDataStagePackets))^00h,c	;volatile
	line	344
	
l4867:
	clrf	((c:_USBDeferOUTDataStagePackets))^00h,c	;volatile
	line	345
	
l4869:
	clrf	((c:_USBBusIsSuspended))^00h,c	;volatile
	line	349
	
l4871:
	movlb	0	; () banked
	clrf	((USBDeviceInit@i))&0ffh
	line	351
	
l4877:; BSR set to: 0

	movf	((USBDeviceInit@i))&0ffh,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryIn)
	movwf	fsr2l
	clrf	fsr2h
	clrf	postinc2
	clrf	postdec2
	line	352
	movf	((USBDeviceInit@i))&0ffh,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryOut)
	movwf	fsr2l
	clrf	fsr2h
	clrf	postinc2
	clrf	postdec2
	line	353
	
l4879:; BSR set to: 0

	movf	((USBDeviceInit@i))&0ffh,w
	addlw	low(_ep_data_in)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	354
	
l4881:; BSR set to: 0

	movf	((USBDeviceInit@i))&0ffh,w
	addlw	low(_ep_data_out)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	349
	
l4883:; BSR set to: 0

	incf	((USBDeviceInit@i))&0ffh
	
l4885:; BSR set to: 0

		movlw	03h-1
	cpfsgt	((USBDeviceInit@i))&0ffh
	goto	u3981
	goto	u3980

u3981:
	goto	l4877
u3980:
	line	358
	
l4887:; BSR set to: 0

		movlw	low(1024+08h)
	movwf	((c:_pBDTEntryIn))^00h,c
	movlw	high(1024+08h)
	movwf	((c:_pBDTEntryIn+1))^00h,c

	line	360
	
l4889:; BSR set to: 0

	movlw	low(016h)
	movwf	((c:3952))^0f00h,c	;volatile
	line	362
	
l4891:; BSR set to: 0

	movlw	high(1072)
	movlb	4	; () banked
	movwf	(1+(1024+02h))&0ffh	;volatile
	movlw	low(1072)
	movwf	(0+(1024+02h))&0ffh	;volatile
	line	363
	
l4893:; BSR set to: 4

	movlw	low(020h)
	movwf	(0+(1024+01h))&0ffh	;volatile
	line	364
	
l4895:; BSR set to: 4

	movlw	low(04h)
	movwf	((1024))&0ffh	;volatile
	line	365
	
l4897:; BSR set to: 4

	bsf	(0+(7/8)+(1024))&0ffh,(7)&7	;volatile
	line	368
	
l4899:; BSR set to: 4

	clrf	((c:_USBActiveConfiguration))^00h,c	;volatile
	line	370
	
l4901:; BSR set to: 4

	movlw	low(0)
	movlb	0	; () banked
	movwf	((_USB1msTickCount))&0ffh	;volatile
	movlw	high(0)
	movwf	((_USB1msTickCount+1))&0ffh	;volatile
	movlw	low highword(0)
	movwf	((_USB1msTickCount+2))&0ffh	;volatile
	movlw	high highword(0)
	movwf	((_USB1msTickCount+3))&0ffh	;volatile
	line	371
	
l4903:; BSR set to: 0

	clrf	((_USBTicksSinceSuspendEnd))&0ffh	;volatile
	line	374
	
l4905:; BSR set to: 0

	clrf	((c:_USBDeviceState))^00h,c	;volatile
	line	375
	
l339:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_USBDeviceInit
	__end_of_USBDeviceInit:
	signat	_USBDeviceInit,89
	global	_memset

;; *************** function _memset *****************
;; Defined at:
;;		line 3 in file "D:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\memset.c"
;; Parameters:    Size  Location     Type
;;  dest            2    0[BANK0 ] PTR void 
;;		 -> USBAlternateInterface(2), BDT(48), UEP1(1), 
;;  c               2    2[BANK0 ] int 
;;  n               2    4[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;  p               2    6[BANK0 ] PTR unsigned char 
;;		 -> USBAlternateInterface(2), BDT(48), UEP1(1), 
;; Return value:  Size  Location     Type
;;                  2    0[BANK0 ] PTR void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       6       0       0       0       0       0       0       0       0
;;      Locals:         0       2       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       8       0       0       0       0       0       0       0       0
;;Total ram usage:        8 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 11
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_USBDeviceInit
;; This function uses a non-reentrant model
;;
psect	text9,class=CODE,space=0,reloc=2,group=2
	file	"D:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\memset.c"
	line	3
global __ptext9
__ptext9:
psect	text9
	file	"D:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\memset.c"
	line	3
	
_memset:; BSR set to: 0

;incstack = 0
	callstack 17
	line	5
	
l4801:
		movff	(memset@dest),(memset@p)
	movff	(memset@dest+1),(memset@p+1)

	line	6
	goto	l4807
	line	7
	
l4803:; BSR set to: 0

	movff	(memset@p),fsr2l
	movff	(memset@p+1),fsr2h
	movff	(memset@c),indf2

	
l4805:; BSR set to: 0

	infsnz	((memset@p))&0ffh
	incf	((memset@p+1))&0ffh
	line	6
	
l4807:
	movlb	0	; () banked
	decf	((memset@n))&0ffh
	btfss	status,0
	decf	((memset@n+1))&0ffh
		incf	((memset@n))&0ffh,w
	bnz	u3941
	incf	((memset@n+1))&0ffh,w
	btfss	status,2
	goto	u3941
	goto	u3940

u3941:
	goto	l4803
u3940:
	line	10
	
l1525:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_memset
	__end_of_memset:
	signat	_memset,12410
	global	_USBDeviceAttach

;; *************** function _USBDeviceAttach *****************
;; Defined at:
;;		line 1358 in file "usb_device.c"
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
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 11
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_initUSBLib
;; This function uses a non-reentrant model
;;
psect	text10,class=CODE,space=0,reloc=2,group=0
	file	"usb_device.c"
	line	1358
global __ptext10
__ptext10:
psect	text10
	file	"usb_device.c"
	line	1358
	
_USBDeviceAttach:; BSR set to: 0

;incstack = 0
	callstack 18
	line	1361
	
l4907:
	movf	((c:_USBDeviceState))^00h,c,w	;volatile
	btfss	status,2
	goto	u3991
	goto	u3990
u3991:
	goto	l397
u3990:
	line	1366
	
l4909:
	clrf	((c:3949))^0f00h,c	;volatile
	line	1369
	clrf	((c:3945))^0f00h,c	;volatile
	line	1373
	
l4911:
	movlw	low(016h)
	movwf	((c:3951))^0f00h,c	;volatile
	movlw	low(09Fh)
	movwf	((c:3947))^0f00h,c	;volatile
	movlw	low(07Bh)
	movwf	((c:3945))^0f00h,c	;volatile
	line	1375
	
l4913:
	bsf	((c:4002))^0f00h,c,5	;volatile
	
l4915:
	bsf	((c:4000))^0f00h,c,5	;volatile
	line	1378
	goto	l394
	
l395:
	bsf	((c:3949))^0f00h,c,3	;volatile
	
l394:
	btfss	((c:3949))^0f00h,c,3	;volatile
	goto	u4001
	goto	u4000
u4001:
	goto	l395
u4000:
	line	1381
	
l4917:
	movlw	low(01h)
	movwf	((c:_USBDeviceState))^00h,c	;volatile
	line	1388
	
l397:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBDeviceAttach
	__end_of_USBDeviceAttach:
	signat	_USBDeviceAttach,89
	global	_handleFrame

;; *************** function _handleFrame *****************
;; Defined at:
;;		line 90 in file "main.c"
;; Parameters:    Size  Location     Type
;;  frame           2   38[BANK0 ] PTR const struct .
;;		 -> main@frame(38), 
;; Auto vars:     Size  Location     Type
;;  op              1   42[BANK0 ] unsigned char 
;;  acknowledges    1   41[BANK0 ] _Bool 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       2       0       0       0       0       0       0       0       0
;;      Locals:         0       2       0       0       0       0       0       0       0       0
;;      Temps:          0       1       0       0       0       0       0       0       0       0
;;      Totals:         0       5       0       0       0       0       0       0       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 15
;; This function calls:
;;		_sendAck
;;		_sendDone
;;		_sendError
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text11,class=CODE,space=0,reloc=2,group=0
	file	"main.c"
	line	90
global __ptext11
__ptext11:
psect	text11
	file	"main.c"
	line	90
	
_handleFrame:
;incstack = 0
	callstack 15
	line	94
	
l5423:
	movlb	0	; () banked
	lfsr	2,02h
	movf	((handleFrame@frame))&0ffh,w
	addwf	fsr2l
	movf	((handleFrame@frame+1))&0ffh,w
	addwfc	fsr2h
	movlw	16
	xorwf	postinc2,w
	btfsc	status,2
	goto	u4591
	goto	u4590

u4591:
	goto	l5427
u4590:
	goto	l77
	line	97
	
l5427:; BSR set to: 0

	lfsr	2,01h
	movf	((handleFrame@frame))&0ffh,w
	addwf	fsr2l
	movf	((handleFrame@frame+1))&0ffh,w
	addwfc	fsr2h
	movlw	2
	xorwf	postinc2,w
	btfsc	status,2
	goto	u4601
	goto	u4600

u4601:
	goto	l5433
u4600:
	
l5429:; BSR set to: 0

	lfsr	2,01h
	movf	((handleFrame@frame))&0ffh,w
	addwf	fsr2l
	movf	((handleFrame@frame+1))&0ffh,w
	addwfc	fsr2h
	movf	indf2,w
	btfsc	status,2
	goto	u4611
	goto	u4610
u4611:
	goto	l5433
u4610:
	goto	l77
	line	100
	
l5433:; BSR set to: 0

	lfsr	2,03h
	movf	((handleFrame@frame))&0ffh,w
	addwf	fsr2l
	movf	((handleFrame@frame+1))&0ffh,w
	addwfc	fsr2h
	btfsc	indf2,(0)&7
	goto	u4621
	goto	u4620
u4621:
	movlw	1
	goto	u4630
u4620:
	movlw	0
u4630:
	movwf	((handleFrame@acknowledges))&0ffh
	line	101
	
l5435:; BSR set to: 0

	movf	((handleFrame@acknowledges))&0ffh,w
	btfss	status,2
	goto	u4641
	goto	u4640
u4641:
	goto	l5439
u4640:
	goto	l77
	line	103
	
l5439:; BSR set to: 0

	lfsr	2,05h
	movf	((handleFrame@frame))&0ffh,w
	addwf	fsr2l
	movf	((handleFrame@frame+1))&0ffh,w
	addwfc	fsr2h
	movf	indf2,w
	btfss	status,2
	goto	u4651
	goto	u4650
u4651:
	goto	l5445
u4650:
	line	104
	
l5441:; BSR set to: 0

		movff	(handleFrame@frame),(sendError@frame)
	movff	(handleFrame@frame+1),(sendError@frame+1)

	movlw	low(0)
	movwf	((sendError@op))&0ffh
	movlw	low(02h)
	movwf	((sendError@code))&0ffh
	call	_sendError	;wreg free
	goto	l77
	line	108
	
l5445:; BSR set to: 0

	lfsr	2,06h
	movf	((handleFrame@frame))&0ffh,w
	addwf	fsr2l
	movf	((handleFrame@frame+1))&0ffh,w
	addwfc	fsr2h
	movf	indf2,w
	movwf	((handleFrame@op))&0ffh
	line	109
	
l5447:; BSR set to: 0

		movff	(handleFrame@frame),(sendAck@frame)
	movff	(handleFrame@frame+1),(sendAck@frame+1)

	call	_sendAck	;wreg free
	line	111
	
l5449:
	movlb	0	; () banked
	movf	((handleFrame@op))&0ffh,w
	btfss	status,2
	goto	u4661
	goto	u4660
u4661:
	goto	l5453
u4660:
	line	112
	
l5451:; BSR set to: 0

		movff	(handleFrame@frame),(sendDone@frame)
	movff	(handleFrame@frame+1),(sendDone@frame+1)

	movff	(handleFrame@op),(sendDone@op)
	call	_sendDone	;wreg free
	line	113
	goto	l77
	line	114
	
l5453:; BSR set to: 0

		movff	(handleFrame@frame),(sendError@frame)
	movff	(handleFrame@frame+1),(sendError@frame+1)

	movff	(handleFrame@op),(sendError@op)
	movlw	low(01h)
	movwf	((sendError@code))&0ffh
	call	_sendError	;wreg free
	line	116
	
l77:
	return	;funcret
	callstack 0
GLOBAL	__end_of_handleFrame
	__end_of_handleFrame:
	signat	_handleFrame,4217
	global	_sendError

;; *************** function _sendError *****************
;; Defined at:
;;		line 83 in file "main.c"
;; Parameters:    Size  Location     Type
;;  frame           2   32[BANK0 ] PTR const struct .
;;		 -> main@frame(38), 
;;  op              1   34[BANK0 ] unsigned char 
;;  code            1   35[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  data            2   36[BANK0 ] unsigned char [2]
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       4       0       0       0       0       0       0       0       0
;;      Locals:         0       2       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       6       0       0       0       0       0       0       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 12
;; This function calls:
;;		_queueFrame
;; This function is called by:
;;		_handleFrame
;; This function uses a non-reentrant model
;;
psect	text12,class=CODE,space=0,reloc=2,group=0
	line	83
global __ptext12
__ptext12:
psect	text12
	file	"main.c"
	line	83
	
_sendError:
;incstack = 0
	callstack 17
	line	85
	
l5419:
	movff	(sendError@op),(sendError@data)
	line	86
	movff	(sendError@code),0+(sendError@data+01h)
	line	87
	
l5421:
	movlw	low(013h)
	movlb	0	; () banked
	movwf	((queueFrame@type))&0ffh
	movlw	low(0)
	movwf	((queueFrame@flags))&0ffh
	lfsr	2,04h
	movf	((sendError@frame))&0ffh,w
	addwf	fsr2l
	movf	((sendError@frame+1))&0ffh,w
	addwfc	fsr2h
	movf	indf2,w
	movwf	((queueFrame@seq))&0ffh
		movlw	low(sendError@data)
	movwf	((queueFrame@data))&0ffh
	clrf	((queueFrame@data+1))&0ffh

	movlw	low(02h)
	movwf	((queueFrame@len))&0ffh
	movlw	(01h)&0ffh
	
	call	_queueFrame
	line	88
	
l73:
	return	;funcret
	callstack 0
GLOBAL	__end_of_sendError
	__end_of_sendError:
	signat	_sendError,12409
	global	_sendDone

;; *************** function _sendDone *****************
;; Defined at:
;;		line 79 in file "main.c"
;; Parameters:    Size  Location     Type
;;  frame           2   32[BANK0 ] PTR const struct .
;;		 -> main@frame(38), 
;;  op              1   34[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       3       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       3       0       0       0       0       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 12
;; This function calls:
;;		_queueFrame
;; This function is called by:
;;		_handleFrame
;; This function uses a non-reentrant model
;;
psect	text13,class=CODE,space=0,reloc=2,group=0
	line	79
global __ptext13
__ptext13:
psect	text13
	file	"main.c"
	line	79
	
_sendDone:
;incstack = 0
	callstack 17
	line	80
	
l5417:
	movlw	low(012h)
	movlb	0	; () banked
	movwf	((queueFrame@type))&0ffh
	movlw	low(0)
	movwf	((queueFrame@flags))&0ffh
	lfsr	2,04h
	movf	((sendDone@frame))&0ffh,w
	addwf	fsr2l
	movf	((sendDone@frame+1))&0ffh,w
	addwfc	fsr2h
	movf	indf2,w
	movwf	((queueFrame@seq))&0ffh
		movlw	low(sendDone@op)
	movwf	((queueFrame@data))&0ffh
	clrf	((queueFrame@data+1))&0ffh

	movlw	low(01h)
	movwf	((queueFrame@len))&0ffh
	movlw	(01h)&0ffh
	
	call	_queueFrame
	line	81
	
l70:
	return	;funcret
	callstack 0
GLOBAL	__end_of_sendDone
	__end_of_sendDone:
	signat	_sendDone,8313
	global	_sendAck

;; *************** function _sendAck *****************
;; Defined at:
;;		line 75 in file "main.c"
;; Parameters:    Size  Location     Type
;;  frame           2   32[BANK0 ] PTR const struct .
;;		 -> main@frame(38), 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       2       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       2       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 14
;; This function calls:
;;		_queueFrame
;; This function is called by:
;;		_handleFrame
;; This function uses a non-reentrant model
;;
psect	text14,class=CODE,space=0,reloc=2,group=0
	line	75
global __ptext14
__ptext14:
psect	text14
	file	"main.c"
	line	75
	
_sendAck:
;incstack = 0
	callstack 15
	line	76
	
l5415:
	movlw	low(011h)
	movlb	0	; () banked
	movwf	((queueFrame@type))&0ffh
	movlw	low(0)
	movwf	((queueFrame@flags))&0ffh
	lfsr	2,04h
	movf	((sendAck@frame))&0ffh,w
	addwf	fsr2l
	movf	((sendAck@frame+1))&0ffh,w
	addwfc	fsr2h
	movf	indf2,w
	movwf	((queueFrame@seq))&0ffh
		movlw	low(0)
	movwf	((queueFrame@data))&0ffh
	movlw	high(0)
	movwf	((queueFrame@data+1))&0ffh

	movlw	low(0)
	movwf	((queueFrame@len))&0ffh
	movlw	(01h)&0ffh
	
	call	_queueFrame
	line	77
	
l67:
	return	;funcret
	callstack 0
GLOBAL	__end_of_sendAck
	__end_of_sendAck:
	signat	_sendAck,4217
	global	_queueFrame

;; *************** function _queueFrame *****************
;; Defined at:
;;		line 44 in file "main.c"
;; Parameters:    Size  Location     Type
;;  node            1    wreg     unsigned char 
;;  type            1   24[BANK0 ] unsigned char 
;;  flags           1   25[BANK0 ] unsigned char 
;;  seq             1   26[BANK0 ] unsigned char 
;;  data            2   27[BANK0 ] PTR const unsigned char 
;;		 -> main@hbData(1), sendError@data(2), sendDone@op(1), NULL(0), 
;;  len             1   29[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  node            1   30[BANK0 ] unsigned char 
;;  n               1   31[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      _Bool 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       6       0       0       0       0       0       0       0       0
;;      Locals:         0       2       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       8       0       0       0       0       0       0       0       0
;;Total ram usage:        8 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 11
;; This function calls:
;;		_proto_build_frame
;; This function is called by:
;;		_sendAck
;;		_sendDone
;;		_sendError
;;		_main
;; This function uses a non-reentrant model
;;
psect	text15,class=CODE,space=0,reloc=2,group=0
	line	44
global __ptext15
__ptext15:
psect	text15
	file	"main.c"
	line	44
	
_queueFrame:
;incstack = 0
	callstack 17
	line	48
	movlb	0	; () banked
	movwf	((queueFrame@node))&0ffh
	
l5391:
		movlw	04h-1
	movlb	0	; () banked
	cpfsgt	((_txCount))&0ffh
	goto	u4571
	goto	u4570

u4571:
	goto	l5397
u4570:
	
l5393:; BSR set to: 0

	movlw	(0)&0ffh
	goto	l57
	line	50
	
l5397:; BSR set to: 0

	movf	((_txTail))&0ffh,w
	mullw	02Ah
	movlw	low(_txQueue)
	addwf	(prodl)^0f00h,c,w
	movwf	((proto_build_frame@out))&0ffh
	movlw	high(_txQueue)
	addwfc	prod+1,w
	movwf	1+((proto_build_frame@out))&0ffh
	movff	(queueFrame@node),(proto_build_frame@node)
	movff	(queueFrame@type),(proto_build_frame@type)
	movff	(queueFrame@flags),(proto_build_frame@flags)
	movff	(queueFrame@seq),(proto_build_frame@seq)
		movff	(queueFrame@data),(proto_build_frame@data)
	movff	(queueFrame@data+1),(proto_build_frame@data+1)

	movff	(queueFrame@len),(proto_build_frame@len)
	call	_proto_build_frame	;wreg free
	movlb	0	; () banked
	movwf	((queueFrame@n))&0ffh
	line	51
	
l5399:; BSR set to: 0

	movf	((queueFrame@n))&0ffh,w
	btfss	status,2
	goto	u4581
	goto	u4580
u4581:
	goto	l5405
u4580:
	goto	l5393
	line	53
	
l5405:; BSR set to: 0

	movlw	low(_txQueueLen)
	addwf	((_txTail))&0ffh,w
	movwf	c:fsr2l
	clrf	1+c:fsr2l
	movlw	high(_txQueueLen)
	addwfc	1+c:fsr2l
	movff	(queueFrame@n),indf2

	line	54
	
l5407:; BSR set to: 0

	incf	((_txTail))&0ffh,w
	andlw	low(03h)
	movwf	((_txTail))&0ffh
	line	55
	
l5409:; BSR set to: 0

	incf	((_txCount))&0ffh
	line	56
	
l5411:; BSR set to: 0

	movlw	(01h)&0ffh
	line	57
	
l57:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_queueFrame
	__end_of_queueFrame:
	signat	_queueFrame,24697
	global	_proto_build_frame

;; *************** function _proto_build_frame *****************
;; Defined at:
;;		line 107 in file "protocol.c"
;; Parameters:    Size  Location     Type
;;  out             2   10[BANK0 ] PTR unsigned char 
;;		 -> txQueue(168), 
;;  node            1   12[BANK0 ] unsigned char 
;;  type            1   13[BANK0 ] unsigned char 
;;  flags           1   14[BANK0 ] unsigned char 
;;  seq             1   15[BANK0 ] unsigned char 
;;  data            2   16[BANK0 ] PTR const unsigned char 
;;		 -> main@hbData(1), sendError@data(2), sendDone@op(1), NULL(0), 
;;  len             1   18[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  crc             2   21[BANK0 ] unsigned short 
;;  i               1   23[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       9       0       0       0       0       0       0       0       0
;;      Locals:         0       3       0       0       0       0       0       0       0       0
;;      Temps:          0       2       0       0       0       0       0       0       0       0
;;      Totals:         0      14       0       0       0       0       0       0       0       0
;;Total ram usage:       14 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 12
;; This function calls:
;;		_proto_crc16
;; This function is called by:
;;		_queueFrame
;; This function uses a non-reentrant model
;;
psect	text16,class=CODE,space=0,reloc=2,group=0
	file	"protocol.c"
	line	107
global __ptext16
__ptext16:
psect	text16
	file	"protocol.c"
	line	107
	
_proto_build_frame:; BSR set to: 0

;incstack = 0
	callstack 15
	line	112
	
l5351:
		movlw	021h-1
	movlb	0	; () banked
	cpfsgt	((proto_build_frame@len))&0ffh
	goto	u4551
	goto	u4550

u4551:
	goto	l5357
u4550:
	
l5353:; BSR set to: 0

	movlw	(0)&0ffh
	goto	l150
	line	114
	
l5357:; BSR set to: 0

	movff	(proto_build_frame@out),fsr2l
	movff	(proto_build_frame@out+1),fsr2h
	movlw	low(0AAh)
	movwf	indf2
	line	115
	
l5359:; BSR set to: 0

	lfsr	2,01h
	movf	((proto_build_frame@out))&0ffh,w
	addwf	fsr2l
	movf	((proto_build_frame@out+1))&0ffh,w
	addwfc	fsr2h
	movlw	low(055h)
	movwf	indf2
	line	116
	
l5361:; BSR set to: 0

	lfsr	2,02h
	movf	((proto_build_frame@out))&0ffh,w
	addwf	fsr2l
	movf	((proto_build_frame@out+1))&0ffh,w
	addwfc	fsr2h
	movlw	low(01h)
	movwf	indf2
	line	117
	
l5363:; BSR set to: 0

	lfsr	2,03h
	movf	((proto_build_frame@out))&0ffh,w
	addwf	fsr2l
	movf	((proto_build_frame@out+1))&0ffh,w
	addwfc	fsr2h
	movff	(proto_build_frame@node),indf2

	line	118
	
l5365:; BSR set to: 0

	lfsr	2,04h
	movf	((proto_build_frame@out))&0ffh,w
	addwf	fsr2l
	movf	((proto_build_frame@out+1))&0ffh,w
	addwfc	fsr2h
	movff	(proto_build_frame@type),indf2

	line	119
	
l5367:; BSR set to: 0

	lfsr	2,05h
	movf	((proto_build_frame@out))&0ffh,w
	addwf	fsr2l
	movf	((proto_build_frame@out+1))&0ffh,w
	addwfc	fsr2h
	movff	(proto_build_frame@flags),indf2

	line	120
	
l5369:; BSR set to: 0

	lfsr	2,06h
	movf	((proto_build_frame@out))&0ffh,w
	addwf	fsr2l
	movf	((proto_build_frame@out+1))&0ffh,w
	addwfc	fsr2h
	movff	(proto_build_frame@seq),indf2

	line	121
	
l5371:; BSR set to: 0

	lfsr	2,07h
	movf	((proto_build_frame@out))&0ffh,w
	addwf	fsr2l
	movf	((proto_build_frame@out+1))&0ffh,w
	addwfc	fsr2h
	movff	(proto_build_frame@len),indf2

	line	122
	
l5373:; BSR set to: 0

	clrf	((proto_build_frame@i))&0ffh
	goto	l5379
	line	123
	
l5375:; BSR set to: 0

	movf	((proto_build_frame@i))&0ffh,w
	addwf	((proto_build_frame@data))&0ffh,w
	movwf	c:fsr2l
	movlw	0
	addwfc	((proto_build_frame@data+1))&0ffh,w
	movwf	1+c:fsr2l
	movf	((proto_build_frame@i))&0ffh,w
	addwf	((proto_build_frame@out))&0ffh,w
	movwf	(??_proto_build_frame+0)&0ffh
	movlw	0
	addwfc	((proto_build_frame@out+1))&0ffh,w
	movwf	(??_proto_build_frame+0+1)&0ffh
	movlw	low(08h)
	addwf	(??_proto_build_frame+0)&0ffh,w
	movwf	c:fsr1l
	movlw	high(08h)
	addwfc	(??_proto_build_frame+0+1)&0ffh,w
	movwf	1+c:fsr1l
	movff	indf2,indf1
	line	122
	
l5377:; BSR set to: 0

	incf	((proto_build_frame@i))&0ffh
	
l5379:; BSR set to: 0

		movf	((proto_build_frame@len))&0ffh,w
	subwf	((proto_build_frame@i))&0ffh,w
	btfss	status,0
	goto	u4561
	goto	u4560

u4561:
	goto	l5375
u4560:
	line	125
	
l5381:; BSR set to: 0

	movlw	low(02h)
	addwf	((proto_build_frame@out))&0ffh,w
	movwf	((proto_crc16@data))&0ffh
	movlw	high(02h)
	addwfc	((proto_build_frame@out+1))&0ffh,w
	movwf	1+((proto_crc16@data))&0ffh
	movf	((proto_build_frame@len))&0ffh,w
	addlw	low(06h)
	movwf	((proto_crc16@len))&0ffh
	call	_proto_crc16	;wreg free
	movff	0+?_proto_crc16,(proto_build_frame@crc)
	movff	1+?_proto_crc16,(proto_build_frame@crc+1)
	line	126
	
l5383:
	movlb	0	; () banked
	movf	((proto_build_frame@len))&0ffh,w
	addwf	((proto_build_frame@out))&0ffh,w
	movwf	(??_proto_build_frame+0)&0ffh
	movlw	0
	addwfc	((proto_build_frame@out+1))&0ffh,w
	movwf	(??_proto_build_frame+0+1)&0ffh
	movlw	low(08h)
	addwf	(??_proto_build_frame+0)&0ffh,w
	movwf	c:fsr2l
	movlw	high(08h)
	addwfc	(??_proto_build_frame+0+1)&0ffh,w
	movwf	1+c:fsr2l
	movff	(proto_build_frame@crc),indf2

	line	127
	
l5385:; BSR set to: 0

	movf	((proto_build_frame@len))&0ffh,w
	addwf	((proto_build_frame@out))&0ffh,w
	movwf	(??_proto_build_frame+0)&0ffh
	movlw	0
	addwfc	((proto_build_frame@out+1))&0ffh,w
	movwf	(??_proto_build_frame+0+1)&0ffh
	movlw	low(09h)
	addwf	(??_proto_build_frame+0)&0ffh,w
	movwf	c:fsr2l
	movlw	high(09h)
	addwfc	(??_proto_build_frame+0+1)&0ffh,w
	movwf	1+c:fsr2l
	movf	((proto_build_frame@crc+1))&0ffh,w
	movwf	indf2,c

	line	128
	
l5387:; BSR set to: 0

	movf	((proto_build_frame@len))&0ffh,w
	addlw	low(0Ah)
	line	129
	
l150:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_proto_build_frame
	__end_of_proto_build_frame:
	signat	_proto_build_frame,28793
	global	_proto_crc16

;; *************** function _proto_crc16 *****************
;; Defined at:
;;		line 12 in file "protocol.c"
;; Parameters:    Size  Location     Type
;;  data            2    0[BANK0 ] PTR const unsigned char 
;;		 -> parser$buf(38), main@parser(42), txQueue(168), 
;;  len             1    2[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  crc             2    8[BANK0 ] unsigned short 
;;  bit             1    7[BANK0 ] unsigned char 
;;  i               1    6[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[BANK0 ] unsigned short 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       3       0       0       0       0       0       0       0       0
;;      Locals:         0       4       0       0       0       0       0       0       0       0
;;      Temps:          0       3       0       0       0       0       0       0       0       0
;;      Totals:         0      10       0       0       0       0       0       0       0       0
;;Total ram usage:       10 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 11
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_proto_parse_byte
;;		_proto_build_frame
;; This function uses a non-reentrant model
;;
psect	text17,class=CODE,space=0,reloc=2,group=0
	line	12
global __ptext17
__ptext17:
psect	text17
	file	"protocol.c"
	line	12
	
_proto_crc16:; BSR set to: 0

;incstack = 0
	callstack 15
	line	13
	
l4715:
	movlb	0	; () banked
	setf	((proto_crc16@crc))&0ffh
	setf	((proto_crc16@crc+1))&0ffh
	line	17
	clrf	((proto_crc16@i))&0ffh
	goto	l4735
	line	18
	
l4717:; BSR set to: 0

	movf	((proto_crc16@i))&0ffh,w
	addwf	((proto_crc16@data))&0ffh,w
	movwf	c:fsr2l
	movlw	0
	addwfc	((proto_crc16@data+1))&0ffh,w
	movwf	1+c:fsr2l
	movf	indf2,w
	movwf	(??_proto_crc16+0)&0ffh
	movf	((??_proto_crc16+0))&0ffh,w
	movwf	(??_proto_crc16+1+1)&0ffh
	clrf	(??_proto_crc16+1)&0ffh
	movf	(??_proto_crc16+1)&0ffh,w
	xorwf	((proto_crc16@crc))&0ffh
	movf	(??_proto_crc16+1+1)&0ffh,w
	xorwf	((proto_crc16@crc+1))&0ffh
	line	19
	
l4719:; BSR set to: 0

	clrf	((proto_crc16@bit))&0ffh
	
l110:; BSR set to: 0

	line	20
	
	btfss	((proto_crc16@crc+1))&0ffh,(15)&7
	goto	u3871
	goto	u3870
u3871:
	goto	l4727
u3870:
	line	21
	
l4725:; BSR set to: 0

	movff	(proto_crc16@crc),??_proto_crc16+0
	movff	(proto_crc16@crc+1),??_proto_crc16+0+1
	bcf	status,0
	rlcf	(??_proto_crc16+0)&0ffh,f
	rlcf	(??_proto_crc16+0+1)&0ffh,f
	movlw	021h
	xorwf	(??_proto_crc16+0)&0ffh,w
	movwf	((proto_crc16@crc))&0ffh
	movlw	010h
	xorwf	(??_proto_crc16+0+1)&0ffh,w
	movwf	1+((proto_crc16@crc))&0ffh
	line	22
	goto	l4729
	line	23
	
l4727:; BSR set to: 0

	bcf	status,0
	rlcf	((proto_crc16@crc))&0ffh,w
	movwf	((proto_crc16@crc))&0ffh
	rlcf	((proto_crc16@crc+1))&0ffh,w
	movwf	1+((proto_crc16@crc))&0ffh
	line	19
	
l4729:; BSR set to: 0

	incf	((proto_crc16@bit))&0ffh
	
l4731:; BSR set to: 0

		movlw	08h-1
	cpfsgt	((proto_crc16@bit))&0ffh
	goto	u3881
	goto	u3880

u3881:
	goto	l110
u3880:
	line	17
	
l4733:; BSR set to: 0

	incf	((proto_crc16@i))&0ffh
	
l4735:; BSR set to: 0

		movf	((proto_crc16@len))&0ffh,w
	subwf	((proto_crc16@i))&0ffh,w
	btfss	status,0
	goto	u3891
	goto	u3890

u3891:
	goto	l4717
u3890:
	
l114:; BSR set to: 0

	line	27
	movff	(proto_crc16@crc),(?_proto_crc16)
	movff	(proto_crc16@crc+1),(?_proto_crc16+1)
	line	28
	
l115:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_proto_crc16
	__end_of_proto_crc16:
	signat	_proto_crc16,8314
	global	_getsUSBUSART

;; *************** function _getsUSBUSART *****************
;; Defined at:
;;		line 485 in file "usb_device_cdc.c"
;; Parameters:    Size  Location     Type
;;  buffer          2   11[BANK0 ] PTR unsigned char 
;;		 -> readBuffer(64), 
;;  len             1   13[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       3       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       1       0       0       0       0       0       0       0       0
;;      Totals:         0       4       0       0       0       0       0       0       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 12
;; This function calls:
;;		_USBTransferOnePacket
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text18,class=CODE,space=0,reloc=2,group=0
	file	"usb_device_cdc.c"
	line	485
global __ptext18
__ptext18:
psect	text18
	file	"usb_device_cdc.c"
	line	485
	
_getsUSBUSART:; BSR set to: 0

;incstack = 0
	callstack 18
	line	487
	
l5037:
	clrf	((c:_cdc_rx_len))^00h,c
	line	489
	
l5039:
	movf	((c:_CDCDataOutHandle))^00h,c,w
iorwf	((c:_CDCDataOutHandle+1))^00h,c,w
	btfsc	status,2
	goto	u4181
	goto	u4180

u4181:
	goto	l5043
u4180:
	
l5041:
	movff	(c:_CDCDataOutHandle),fsr2l
	movff	(c:_CDCDataOutHandle+1),fsr2h
	btfsc	indf2,(7)&7
	goto	u4191
	goto	u4190
u4191:
	goto	l5057
u4190:
	line	495
	
l5043:
	lfsr	2,01h
	movf	((c:_CDCDataOutHandle))^00h,c,w
	addwf	fsr2l
	movf	((c:_CDCDataOutHandle+1))^00h,c,w
	addwfc	fsr2h
	movlb	0	; () banked
		movf	((getsUSBUSART@len))&0ffh,w
	subwf	postinc2,w
	btfsc	status,0
	goto	u4201
	goto	u4200

u4201:
	goto	l5047
u4200:
	line	496
	
l5045:; BSR set to: 0

	lfsr	2,01h
	movf	((c:_CDCDataOutHandle))^00h,c,w
	addwf	fsr2l
	movf	((c:_CDCDataOutHandle+1))^00h,c,w
	addwfc	fsr2h
	movf	indf2,w
	movwf	((getsUSBUSART@len))&0ffh
	line	501
	
l5047:; BSR set to: 0

	clrf	((c:_cdc_rx_len))^00h,c
	goto	l5053
	line	502
	
l5049:; BSR set to: 0

	movlw	low(1344)
	addwf	((c:_cdc_rx_len))^00h,c,w
	movwf	c:fsr2l
	clrf	1+c:fsr2l
	movlw	high(1344)
	addwfc	1+c:fsr2l
	movf	((c:_cdc_rx_len))^00h,c,w
	addwf	((getsUSBUSART@buffer))&0ffh,w
	movwf	c:fsr1l
	movlw	0
	addwfc	((getsUSBUSART@buffer+1))&0ffh,w
	movwf	1+c:fsr1l
	movff	indf2,indf1
	line	501
	
l5051:; BSR set to: 0

	incf	((c:_cdc_rx_len))^00h,c
	
l5053:; BSR set to: 0

		movf	((getsUSBUSART@len))&0ffh,w
	subwf	((c:_cdc_rx_len))^00h,c,w
	btfss	status,0
	goto	u4211
	goto	u4210

u4211:
	goto	l5049
u4210:
	line	508
	
l5055:; BSR set to: 0

	movlw	low(0)
	movwf	((USBTransferOnePacket@dir))&0ffh
		movlw	low(1344)
	movwf	((USBTransferOnePacket@data))&0ffh
	movlw	high(1344)
	movwf	((USBTransferOnePacket@data+1))&0ffh

	movlw	low(040h)
	movwf	((USBTransferOnePacket@len))&0ffh
	movlw	(02h)&0ffh
	
	call	_USBTransferOnePacket
	movff	0+?_USBTransferOnePacket,(c:_CDCDataOutHandle)
	movff	1+?_USBTransferOnePacket,(c:_CDCDataOutHandle+1)
	line	512
	
l5057:
	movf	((c:_cdc_rx_len))^00h,c,w
	line	514
	
l670:
	return	;funcret
	callstack 0
GLOBAL	__end_of_getsUSBUSART
	__end_of_getsUSBUSART:
	signat	_getsUSBUSART,8313
	global	_CDCTxService

;; *************** function _CDCTxService *****************
;; Defined at:
;;		line 836 in file "usb_device_cdc.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  byte_to_send    1   12[BANK0 ] unsigned char 
;;  i               1   11[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       2       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       2       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 12
;; This function calls:
;;		_USBTransferOnePacket
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text19,class=CODE,space=0,reloc=2,group=0
	line	836
global __ptext19
__ptext19:
psect	text19
	file	"usb_device_cdc.c"
	line	836
	
_CDCTxService:
;incstack = 0
	callstack 18
	line	841
	
l5173:
	bcf	((c:4000))^0f00h,c,5	;volatile
	line	845
	
l5175:
	movlb	0	; () banked
	movf	((_CDCDataInHandle))&0ffh,w
iorwf	((_CDCDataInHandle+1))&0ffh,w
	btfsc	status,2
	goto	u4321
	goto	u4320

u4321:
	goto	l5181
u4320:
	
l5177:; BSR set to: 0

	movff	(_CDCDataInHandle),fsr2l
	movff	(_CDCDataInHandle+1),fsr2h
	btfss	indf2,(7)&7
	goto	u4331
	goto	u4330
u4331:
	goto	l5181
u4330:
	line	847
	
l5179:; BSR set to: 0

	bsf	((c:4000))^0f00h,c,5	;volatile
	line	848
	goto	l692
	line	856
	
l5181:; BSR set to: 0

		movlw	3
	xorwf	((c:_cdc_trf_state))^00h,c,w
	btfss	status,2
	goto	u4341
	goto	u4340

u4341:
	goto	l5185
u4340:
	line	857
	
l5183:; BSR set to: 0

	clrf	((c:_cdc_trf_state))^00h,c
	line	862
	
l5185:; BSR set to: 0

	movf	((c:_cdc_trf_state))^00h,c,w
	btfss	status,2
	goto	u4351
	goto	u4350
u4351:
	goto	l5189
u4350:
	line	864
	
l5187:; BSR set to: 0

	bsf	((c:4000))^0f00h,c,5	;volatile
	line	865
	goto	l692
	line	871
	
l5189:; BSR set to: 0

		movlw	2
	xorwf	((c:_cdc_trf_state))^00h,c,w
	btfss	status,2
	goto	u4361
	goto	u4360

u4361:
	goto	l5195
u4360:
	line	873
	
l5191:; BSR set to: 0

	movlw	low(01h)
	movwf	((USBTransferOnePacket@dir))&0ffh
		movlw	low(0)
	movwf	((USBTransferOnePacket@data))&0ffh
	movlw	high(0)
	movwf	((USBTransferOnePacket@data+1))&0ffh

	movlw	low(0)
	movwf	((USBTransferOnePacket@len))&0ffh
	movlw	(02h)&0ffh
	
	call	_USBTransferOnePacket
	movff	0+?_USBTransferOnePacket,(_CDCDataInHandle)
	movff	1+?_USBTransferOnePacket,(_CDCDataInHandle+1)
	line	875
	
l5193:
	movlw	low(03h)
	movwf	((c:_cdc_trf_state))^00h,c
	line	876
	goto	l5239
	line	877
	
l5195:; BSR set to: 0

		decf	((c:_cdc_trf_state))^00h,c,w
	btfss	status,2
	goto	u4371
	goto	u4370

u4371:
	goto	l5239
u4370:
	line	882
	
l5197:; BSR set to: 0

		movlw	041h-1
	cpfsgt	((c:_cdc_tx_len))^00h,c
	goto	u4381
	goto	u4380

u4381:
	goto	l698
u4380:
	line	883
	
l5199:; BSR set to: 0

	movlw	low(040h)
	movwf	((CDCTxService@byte_to_send))&0ffh
	goto	l5201
	line	884
	
l698:; BSR set to: 0

	line	885
	movff	(c:_cdc_tx_len),(CDCTxService@byte_to_send)
	line	890
	
l5201:; BSR set to: 0

	movf	((CDCTxService@byte_to_send))&0ffh,w
	subwf	((c:_cdc_tx_len))^00h,c,w
	movwf	((c:_cdc_tx_len))^00h,c
	line	892
		movlw	low(1280)
	movlb	1	; () banked
	movwf	((_pCDCDst))&0ffh
	movlw	high(1280)
	movwf	((_pCDCDst+1))&0ffh

	line	894
	
l5203:; BSR set to: 1

	movff	(CDCTxService@byte_to_send),(CDCTxService@i)
	line	895
	
l5205:; BSR set to: 1

	movlb	0	; () banked
	movf	((_cdc_mem_type))&0ffh,w
	btfss	status,2
	goto	u4391
	goto	u4390
u4391:
	goto	l5227
u4390:
	goto	l5217
	line	899
	
l5209:; BSR set to: 0

	movff	(_pCDCSrc),fsr2l
	movff	(_pCDCSrc+1),fsr2h
	movff	(_pCDCDst),fsr1l
	movff	(_pCDCDst+1),fsr1h
	movff	indf2,indf1
	line	900
	
l5211:; BSR set to: 0

	movlb	1	; () banked
	infsnz	((_pCDCDst))&0ffh
	incf	((_pCDCDst+1))&0ffh
	line	901
	
l5213:; BSR set to: 1

	infsnz	((_pCDCSrc))&0ffh
	incf	((_pCDCSrc+1))&0ffh
	line	902
	
l5215:; BSR set to: 1

	movlb	0	; () banked
	decf	((CDCTxService@i))&0ffh
	line	897
	
l5217:; BSR set to: 0

	movf	((CDCTxService@i))&0ffh,w
	btfss	status,2
	goto	u4401
	goto	u4400
u4401:
	goto	l5209
u4400:
	goto	l5229
	line	909
	
l5219:; BSR set to: 0

	movff	(_pCDCSrc),fsr2l
	movff	(_pCDCSrc+1),fsr2h
	movff	(_pCDCDst),fsr1l
	movff	(_pCDCDst+1),fsr1h
	movff	indf2,indf1
	line	910
	
l5221:; BSR set to: 0

	movlb	1	; () banked
	infsnz	((_pCDCDst))&0ffh
	incf	((_pCDCDst+1))&0ffh
	line	911
	
l5223:; BSR set to: 1

	infsnz	((_pCDCSrc))&0ffh
	incf	((_pCDCSrc+1))&0ffh
	line	912
	
l5225:; BSR set to: 1

	movlb	0	; () banked
	decf	((CDCTxService@i))&0ffh
	line	907
	
l5227:; BSR set to: 0

	movf	((CDCTxService@i))&0ffh,w
	btfss	status,2
	goto	u4411
	goto	u4410
u4411:
	goto	l5219
u4410:
	line	920
	
l5229:; BSR set to: 0

	movf	((c:_cdc_tx_len))^00h,c,w
	btfss	status,2
	goto	u4421
	goto	u4420
u4421:
	goto	l5237
u4420:
	line	922
	
l5231:; BSR set to: 0

		movlw	64
	xorwf	((CDCTxService@byte_to_send))&0ffh,w
	btfss	status,2
	goto	u4431
	goto	u4430

u4431:
	goto	l5235
u4430:
	line	923
	
l5233:; BSR set to: 0

	movlw	low(02h)
	movwf	((c:_cdc_trf_state))^00h,c
	goto	l5237
	line	925
	
l5235:; BSR set to: 0

	movlw	low(03h)
	movwf	((c:_cdc_trf_state))^00h,c
	line	927
	
l5237:; BSR set to: 0

	movlw	low(01h)
	movwf	((USBTransferOnePacket@dir))&0ffh
		movlw	low(1280)
	movwf	((USBTransferOnePacket@data))&0ffh
	movlw	high(1280)
	movwf	((USBTransferOnePacket@data+1))&0ffh

	movff	(CDCTxService@byte_to_send),(USBTransferOnePacket@len)
	movlw	(02h)&0ffh
	
	call	_USBTransferOnePacket
	movff	0+?_USBTransferOnePacket,(_CDCDataInHandle)
	movff	1+?_USBTransferOnePacket,(_CDCDataInHandle+1)
	line	931
	
l5239:
	bsf	((c:4000))^0f00h,c,5	;volatile
	line	932
	
l692:
	return	;funcret
	callstack 0
GLOBAL	__end_of_CDCTxService
	__end_of_CDCTxService:
	signat	_CDCTxService,89
	global	_USBTransferOnePacket

;; *************** function _USBTransferOnePacket *****************
;; Defined at:
;;		line 1001 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;  ep              1    wreg     unsigned char 
;;  dir             1    0[BANK0 ] unsigned char 
;;  data            2    1[BANK0 ] PTR unsigned char 
;;		 -> cdc_data_tx(64), cdc_data_rx(64), NULL(0), 
;;  len             1    3[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  ep              1    8[BANK0 ] unsigned char 
;;  handle          2    9[BANK0 ] PTR volatile struct __BD
;;		 -> RAM(2047), BDT(48), NULL(0), 
;; Return value:  Size  Location     Type
;;                  2    0[BANK0 ] PTR void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       4       0       0       0       0       0       0       0       0
;;      Locals:         0       3       0       0       0       0       0       0       0       0
;;      Temps:          0       4       0       0       0       0       0       0       0       0
;;      Totals:         0      11       0       0       0       0       0       0       0       0
;;Total ram usage:       11 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 11
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_getsUSBUSART
;;		_CDCTxService
;;		_USBCDCEventHandler
;; This function uses a non-reentrant model
;;
psect	text20,class=CODE,space=0,reloc=2,group=0
	file	"usb_device.c"
	line	1001
global __ptext20
__ptext20:
psect	text20
	file	"usb_device.c"
	line	1001
	
_USBTransferOnePacket:
;incstack = 0
	callstack 18
	line	1006
	movlb	0	; () banked
	movwf	((USBTransferOnePacket@ep))&0ffh
	
l4919:
	movlb	0	; () banked
	movf	((USBTransferOnePacket@dir))&0ffh,w
	btfsc	status,2
	goto	u4011
	goto	u4010
u4011:
	goto	l4923
u4010:
	line	1009
	
l4921:; BSR set to: 0

	movf	((USBTransferOnePacket@ep))&0ffh,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryIn)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(USBTransferOnePacket@handle)
	movff	postdec2,(USBTransferOnePacket@handle+1)
	line	1010
	goto	l4925
	line	1014
	
l4923:; BSR set to: 0

	movf	((USBTransferOnePacket@ep))&0ffh,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryOut)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(USBTransferOnePacket@handle)
	movff	postdec2,(USBTransferOnePacket@handle+1)
	line	1019
	
l4925:; BSR set to: 0

	movf	((USBTransferOnePacket@handle))&0ffh,w
iorwf	((USBTransferOnePacket@handle+1))&0ffh,w
	btfss	status,2
	goto	u4021
	goto	u4020

u4021:
	goto	l4931
u4020:
	line	1021
	
l4927:; BSR set to: 0

		movlw	low(0)
	movwf	((?_USBTransferOnePacket))&0ffh
	movlw	high(0)
	movwf	((?_USBTransferOnePacket+1))&0ffh

	goto	l375
	line	1035
	
l4931:; BSR set to: 0

	lfsr	2,02h
	movf	((USBTransferOnePacket@handle))&0ffh,w
	addwf	fsr2l
	movf	((USBTransferOnePacket@handle+1))&0ffh,w
	addwfc	fsr2h
	movff	(USBTransferOnePacket@data),postinc2
	movff	(USBTransferOnePacket@data+1),postdec2
	line	1036
	lfsr	2,01h
	movf	((USBTransferOnePacket@handle))&0ffh,w
	addwf	fsr2l
	movf	((USBTransferOnePacket@handle+1))&0ffh,w
	addwfc	fsr2h
	movff	(USBTransferOnePacket@len),indf2

	line	1037
	
l4933:; BSR set to: 0

	movff	(USBTransferOnePacket@handle),fsr2l
	movff	(USBTransferOnePacket@handle+1),fsr2h
	movlw	040h
	andwf	indf2
	line	1038
	
l4935:; BSR set to: 0

	movff	(USBTransferOnePacket@handle),fsr2l
	movff	(USBTransferOnePacket@handle+1),fsr2h
	movlw	0+(3/8)
	bsf	plusw2,(3)&7
	line	1039
	
l4937:; BSR set to: 0

	movff	(USBTransferOnePacket@handle),fsr2l
	movff	(USBTransferOnePacket@handle+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	1042
	
l4939:; BSR set to: 0

	movf	((USBTransferOnePacket@dir))&0ffh,w
	btfsc	status,2
	goto	u4031
	goto	u4030
u4031:
	goto	l4943
u4030:
	line	1045
	
l4941:; BSR set to: 0

	movf	((USBTransferOnePacket@ep))&0ffh,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryIn)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,??_USBTransferOnePacket+0
	movff	postdec2,??_USBTransferOnePacket+0+1
	movlw	04h
	xorwf	(??_USBTransferOnePacket+0)&0ffh,w
	movwf	(??_USBTransferOnePacket+2)&0ffh
	movf	(??_USBTransferOnePacket+0+1)&0ffh,w
	movwf	1+(??_USBTransferOnePacket+2)&0ffh
	movf	((USBTransferOnePacket@ep))&0ffh,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryIn)
	movwf	fsr2l
	clrf	fsr2h
	movff	??_USBTransferOnePacket+2,postinc2
	movff	??_USBTransferOnePacket+2+1,postdec2

	line	1046
	goto	l4945
	line	1050
	
l4943:; BSR set to: 0

	movf	((USBTransferOnePacket@ep))&0ffh,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryOut)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,??_USBTransferOnePacket+0
	movff	postdec2,??_USBTransferOnePacket+0+1
	movlw	04h
	xorwf	(??_USBTransferOnePacket+0)&0ffh,w
	movwf	(??_USBTransferOnePacket+2)&0ffh
	movf	(??_USBTransferOnePacket+0+1)&0ffh,w
	movwf	1+(??_USBTransferOnePacket+2)&0ffh
	movf	((USBTransferOnePacket@ep))&0ffh,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryOut)
	movwf	fsr2l
	clrf	fsr2h
	movff	??_USBTransferOnePacket+2,postinc2
	movff	??_USBTransferOnePacket+2+1,postdec2

	line	1052
	
l4945:; BSR set to: 0

		movff	(USBTransferOnePacket@handle),(?_USBTransferOnePacket)
	movff	(USBTransferOnePacket@handle+1),(?_USBTransferOnePacket+1)

	line	1053
	
l375:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_USBTransferOnePacket
	__end_of_USBTransferOnePacket:
	signat	_USBTransferOnePacket,16506
	global	_mainISR

;; *************** function _mainISR *****************
;; Defined at:
;;		line 171 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:         10       0       0       0       0       0       0       0       0       0
;;      Totals:        10       0       0       0       0       0       0       0       0       0
;;Total ram usage:       10 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 10
;; This function calls:
;;		_processUSBTasks
;; This function is called by:
;;		Interrupt level 2
;; This function uses a non-reentrant model
;;
psect	intcode,class=CODE,space=0,reloc=2
	file	"D:\Trabajo\Dobladora\pic\build\dobladora_pic.s"
	line	#
global __pintcode
__pintcode:
psect	intcode
	file	"main.c"
	line	171
	
_mainISR:; BSR set to: 0

;incstack = 0
	callstack 15
	bsf int$flags,1,c ;set compiler interrupt flag (level 2)
	global	int_func
	call	int_func,f	;refresh shadow registers
psect	intcode_body,class=CODE,space=0,reloc=2
global __pintcode_body
__pintcode_body:
int_func:

	pop	; remove dummy address from shadow register refresh
	movff	fsr1l+0,??_mainISR+0
	movff	fsr1h+0,??_mainISR+1
	movff	fsr2l+0,??_mainISR+2
	movff	fsr2h+0,??_mainISR+3
	movff	prodl+0,??_mainISR+4
	movff	prodh+0,??_mainISR+5
	movff	tblptrl+0,??_mainISR+6
	movff	tblptrh+0,??_mainISR+7
	movff	tblptru+0,??_mainISR+8
	movff	tablat+0,??_mainISR+9
	line	172
	
i2l4591:
	call	_processUSBTasks	;wreg free
	line	174
	
i2l4593:
	btfss	((c:3998))^0f00h,c,0	;volatile
	goto	i2u377_41
	goto	i2u377_40
i2u377_41:
	goto	i2l105
i2u377_40:
	line	175
	
i2l4595:
	bcf	((c:3998))^0f00h,c,0	;volatile
	line	176
	
i2l4597:
	movlw	low(0FAh)
	movwf	((c:4047))^0f00h,c	;volatile
	line	177
	movlw	low(024h)
	movwf	((c:4046))^0f00h,c	;volatile
	line	178
	
i2l4599:
	movlw	low(01h)
	movlb	0	; () banked
	addwf	((_systemMs))&0ffh	;volatile
	movlw	0
	addwfc	((_systemMs+1))&0ffh	;volatile
	addwfc	((_systemMs+2))&0ffh	;volatile
	addwfc	((_systemMs+3))&0ffh	;volatile
	line	180
	
i2l105:
	movff	??_mainISR+9,tablat+0
	movff	??_mainISR+8,tblptru+0
	movff	??_mainISR+7,tblptrh+0
	movff	??_mainISR+6,tblptrl+0
	movff	??_mainISR+5,prodh+0
	movff	??_mainISR+4,prodl+0
	movff	??_mainISR+3,fsr2h+0
	movff	??_mainISR+2,fsr2l+0
	movff	??_mainISR+1,fsr1h+0
	movff	??_mainISR+0,fsr1l+0
	bcf int$flags,1,c ;clear compiler interrupt flag (level 2)
	retfie f
	callstack 0
GLOBAL	__end_of_mainISR
	__end_of_mainISR:
	signat	_mainISR,89
	global	_processUSBTasks

;; *************** function _processUSBTasks *****************
;; Defined at:
;;		line 19 in file "usb_cdc_lib.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 9
;; This function calls:
;;		_USBDeviceTasks
;; This function is called by:
;;		_mainISR
;; This function uses a non-reentrant model
;;
psect	text22,class=CODE,space=0,reloc=2,inline,group=0
	file	"usb_cdc_lib.c"
	line	19
global __ptext22
__ptext22:
psect	text22
	file	"usb_cdc_lib.c"
	line	19
	
_processUSBTasks:
;incstack = 0
	callstack 15
	line	21
	
i2l4531:
	btfss	((c:4082))^0f00h,c,6	;volatile
	goto	i2u365_41
	goto	i2u365_40
i2u365_41:
	goto	i2l177
i2u365_40:
	line	23
	
i2l4533:
	btfss	((c:4000))^0f00h,c,5	;volatile
	goto	i2u366_41
	goto	i2u366_40
i2u366_41:
	goto	i2l177
i2u366_40:
	
i2l4535:
	btfss	((c:4001))^0f00h,c,5	;volatile
	goto	i2u367_41
	goto	i2u367_40
i2u367_41:
	goto	i2l177
i2u367_40:
	line	25
	
i2l4537:
	call	_USBDeviceTasks	;wreg free
	line	28
	
i2l177:
	return	;funcret
	callstack 0
GLOBAL	__end_of_processUSBTasks
	__end_of_processUSBTasks:
	signat	_processUSBTasks,89
	global	_USBDeviceTasks

;; *************** function _USBDeviceTasks *****************
;; Defined at:
;;		line 481 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1   31[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 8
;; This function calls:
;;		_USBCtrlEPAllowStatusStage
;;		_USBCtrlEPService
;;		_USBIncrement1msInternalTimers
;;		_USBStallHandler
;;		_USBSuspend
;;		_USBWakeFromSuspend
;;		_USER_USB_CALLBACK_EVENT_HANDLER
;;		i2_USBDeviceInit
;; This function is called by:
;;		_processUSBTasks
;; This function uses a non-reentrant model
;;
psect	text23,class=CODE,space=0,reloc=2,group=0
	file	"usb_device.c"
	line	481
global __ptext23
__ptext23:
psect	text23
	file	"usb_device.c"
	line	481
	
_USBDeviceTasks:
;incstack = 0
	callstack 15
	line	594
	
i2l4109:
		decf	((c:_USBDeviceState))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u299_41
	goto	i2u299_40

i2u299_41:
	goto	i2l4117
i2u299_40:
	line	605
	
i2l4111:
	btfsc	((c:3949))^0f00h,c,5	;volatile
	goto	i2u300_41
	goto	i2u300_40
i2u300_41:
	goto	i2l4117
i2u300_40:
	line	612
	
i2l4113:
	clrf	((c:3944))^0f00h,c	;volatile
	line	618
	bsf	((c:3945))^0f00h,c,0	;volatile
	line	619
	bsf	((c:3945))^0f00h,c,4	;volatile
	line	620
	
i2l4115:
	movlw	low(02h)
	movwf	((c:_USBDeviceState))^00h,c	;volatile
	line	640
	
i2l4117:
	btfss	((c:3944))^0f00h,c,2	;volatile
	goto	i2u301_41
	goto	i2u301_40
i2u301_41:
	goto	i2l4125
i2u301_40:
	
i2l4119:
	btfss	((c:3945))^0f00h,c,2	;volatile
	goto	i2u302_41
	goto	i2u302_40
i2u302_41:
	goto	i2l4125
i2u302_40:
	line	642
	
i2l4121:
	bcf	(0+(2/8)+(c:3944))^0f00h,c,(2)&7	;volatile
	line	646
	
i2l4123:
	call	_USBWakeFromSuspend	;wreg free
	line	653
	
i2l4125:
	btfss	((c:3949))^0f00h,c,1	;volatile
	goto	i2u303_41
	goto	i2u303_40
i2u303_41:
	goto	i2l345
i2u303_40:
	line	655
	
i2l4127:
	bcf	((c:4001))^0f00h,c,5	;volatile
	line	656
	goto	i2l346
	line	657
	
i2l345:
	line	669
	btfss	((c:3944))^0f00h,c,0	;volatile
	goto	i2u304_41
	goto	i2u304_40
i2u304_41:
	goto	i2l4139
i2u304_40:
	
i2l4129:
	btfss	((c:3945))^0f00h,c,0	;volatile
	goto	i2u305_41
	goto	i2u305_40
i2u305_41:
	goto	i2l4139
i2u305_40:
	line	671
	
i2l4131:
	call	i2_USBDeviceInit	;wreg free
	line	675
	
i2l4133:
	bsf	((c:4000))^0f00h,c,5	;volatile
	line	677
	
i2l4135:
	movlw	low(04h)
	movwf	((c:_USBDeviceState))^00h,c	;volatile
	line	687
	
i2l4137:
	bcf	(0+(0/8)+(c:3944))^0f00h,c,(0)&7	;volatile
	line	693
	
i2l4139:
	btfss	((c:3944))^0f00h,c,4	;volatile
	goto	i2u306_41
	goto	i2u306_40
i2u306_41:
	goto	i2l4145
i2u306_40:
	
i2l4141:
	btfss	((c:3945))^0f00h,c,4	;volatile
	goto	i2u307_41
	goto	i2u307_40
i2u307_41:
	goto	i2l4145
i2u307_40:
	line	700
	
i2l4143:
	call	_USBSuspend	;wreg free
	line	714
	
i2l4145:
	btfss	((c:3944))^0f00h,c,6	;volatile
	goto	i2u308_41
	goto	i2u308_40
i2u308_41:
	goto	i2l4163
i2u308_40:
	line	717
	
i2l4147:
	btfss	((c:3945))^0f00h,c,6	;volatile
	goto	i2u309_41
	goto	i2u309_40
i2u309_41:
	goto	i2l4151
i2u309_40:
	line	719
	
i2l4149:
	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event+1))^00h,c
	movlw	low(073h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event))^00h,c
		movlw	low(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata))^00h,c
	movlw	high(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata+1))^00h,c

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size+1))^00h,c
	movlw	low(01h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size))^00h,c
	call	_USER_USB_CALLBACK_EVENT_HANDLER	;wreg free
	line	721
	
i2l4151:
	bcf	(0+(6/8)+(c:3944))^0f00h,c,(6)&7	;volatile
	line	724
	
i2l4153:
	call	_USBIncrement1msInternalTimers	;wreg free
	line	741
	
i2l4155:
	movf	((c:_USBStatusStageTimeoutCounter))^00h,c,w	;volatile
	btfsc	status,2
	goto	i2u310_41
	goto	i2u310_40
i2u310_41:
	goto	i2l4159
i2u310_40:
	line	743
	
i2l4157:
	decf	((c:_USBStatusStageTimeoutCounter))^00h,c	;volatile
	line	750
	
i2l4159:
	movf	((c:_USBStatusStageTimeoutCounter))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u311_41
	goto	i2u311_40
i2u311_41:
	goto	i2l4163
i2u311_40:
	line	752
	
i2l4161:
	call	_USBCtrlEPAllowStatusStage	;wreg free
	line	757
	
i2l4163:
	btfss	((c:3944))^0f00h,c,5	;volatile
	goto	i2u312_41
	goto	i2u312_40
i2u312_41:
	goto	i2l4169
i2u312_40:
	
i2l4165:
	btfss	((c:3945))^0f00h,c,5	;volatile
	goto	i2u313_41
	goto	i2u313_40
i2u313_41:
	goto	i2l4169
i2u313_40:
	line	759
	
i2l4167:
	call	_USBStallHandler	;wreg free
	line	762
	
i2l4169:
	btfss	((c:3944))^0f00h,c,1	;volatile
	goto	i2u314_41
	goto	i2u314_40
i2u314_41:
	goto	i2l4177
i2u314_40:
	
i2l4171:
	btfss	((c:3945))^0f00h,c,1	;volatile
	goto	i2u315_41
	goto	i2u315_40
i2u315_41:
	goto	i2l4177
i2u315_40:
	line	764
	
i2l4173:
	movlw	high(07FFFh)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event+1))^00h,c
	setf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event))^00h,c
		movlw	low(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata))^00h,c
	movlw	high(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata+1))^00h,c

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size+1))^00h,c
	movlw	low(01h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size))^00h,c
	call	_USER_USB_CALLBACK_EVENT_HANDLER	;wreg free
	line	765
	
i2l4175:
	clrf	((c:3946))^0f00h,c	;volatile
	line	780
	
i2l4177:
		movlw	04h-0
	cpfslt	((c:_USBDeviceState))^00h,c	;volatile
	goto	i2u316_41
	goto	i2u316_40

i2u316_41:
	goto	i2l355
i2u316_40:
	line	782
	
i2l4179:
	bcf	((c:4001))^0f00h,c,5	;volatile
	line	783
	goto	i2l346
	line	784
	
i2l355:
	line	789
	btfss	((c:3945))^0f00h,c,3	;volatile
	goto	i2u317_41
	goto	i2u317_40
i2u317_41:
	goto	i2l356
i2u317_40:
	line	791
	
i2l4181:
	clrf	((c:USBDeviceTasks@i))^00h,c
	
i2l357:
	line	793
	btfss	((c:3944))^0f00h,c,3	;volatile
	goto	i2u318_41
	goto	i2u318_40
i2u318_41:
	goto	i2l356
i2u318_40:
	line	796
	
i2l4187:
	movff	(c:3948),(c:_USTATcopy)	;volatile
	line	797
	
i2l4189:
	rrcf	((c:_USTATcopy))^00h,c,w	;volatile
	rrcf	wreg,f
	rrcf	wreg,f
	andlw	(1<<4)-1
	movwf	((c:_endpoint_number))^00h,c	;volatile
	line	799
	
i2l4191:
	bcf	(0+(3/8)+(c:3944))^0f00h,c,(3)&7	;volatile
	line	804
	
i2l4193:
	btfsc	((c:_USTATcopy))^00h,c,2	;volatile
	goto	i2u319_41
	goto	i2u319_40
i2u319_41:
	goto	i2l4197
i2u319_40:
	line	806
	
i2l4195:
	movf	((c:_endpoint_number))^00h,c,w
	addlw	low(_ep_data_out)
	movwf	fsr2l
	clrf	fsr2h
	btg	c:indf2,0
	line	807
	goto	i2l4199
	line	810
	
i2l4197:
	movf	((c:_endpoint_number))^00h,c,w
	addlw	low(_ep_data_in)
	movwf	fsr2l
	clrf	fsr2h
	btg	c:indf2,0
	line	816
	
i2l4199:
	movf	((c:_endpoint_number))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u320_41
	goto	i2u320_40
i2u320_41:
	goto	i2l4203
i2u320_40:
	line	818
	
i2l4201:
	call	_USBCtrlEPService	;wreg free
	line	819
	goto	i2l4205
	line	822
	
i2l4203:
	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event+1))^00h,c
	movlw	low(072h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event))^00h,c
		movlw	low(_USTATcopy)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata))^00h,c
	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata+1))^00h,c

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size+1))^00h,c
	movlw	low(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size))^00h,c
	call	_USER_USB_CALLBACK_EVENT_HANDLER	;wreg free
	line	791
	
i2l4205:
	incf	((c:USBDeviceTasks@i))^00h,c
	
i2l4207:
		movlw	04h-1
	cpfsgt	((c:USBDeviceTasks@i))^00h,c
	goto	i2u321_41
	goto	i2u321_40

i2u321_41:
	goto	i2l357
i2u321_40:
	line	830
	
i2l356:
	line	832
	bcf	((c:4001))^0f00h,c,5	;volatile
	line	833
	
i2l346:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBDeviceTasks
	__end_of_USBDeviceTasks:
	signat	_USBDeviceTasks,89
	global	i2_USBDeviceInit

;; *************** function i2_USBDeviceInit *****************
;; Defined at:
;;		line 281 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1    8[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		i2_memset
;; This function is called by:
;;		_USBDeviceTasks
;; This function uses a non-reentrant model
;;
psect	text24,class=CODE,space=0,reloc=2,group=0
	line	281
global __ptext24
__ptext24:
psect	text24
	file	"usb_device.c"
	line	281
	
i2_USBDeviceInit:
;incstack = 0
	callstack 21
	line	285
	
i2l3923:
	bcf	((c:4000))^0f00h,c,5	;volatile
	line	292
	clrf	((c:3946))^0f00h,c	;volatile
	line	295
	clrf	((c:3944))^0f00h,c	;volatile
	line	298
	clrf	((c:3952))^0f00h,c	;volatile
	line	300
	
i2l3925:
		movlw	low(3953)
	movwf	((c:i2memset@dest))^00h,c
	movlw	high(3953)
	movwf	((c:i2memset@dest+1))^00h,c

	clrf	((c:i2memset@c+1))^00h,c
	movlw	low(0)
	movwf	((c:i2memset@c))^00h,c
	clrf	((c:i2memset@n+1))^00h,c
	movlw	low(02h)
	movwf	((c:i2memset@n))^00h,c
	call	i2_memset	;wreg free
	line	302
	
i2l3927:
	movlw	low(016h)
	movwf	((c:3951))^0f00h,c	;volatile
	
i2l3929:
	movlw	low(09Fh)
	movwf	((c:3947))^0f00h,c	;volatile
	
i2l3931:
	movlw	low(07Bh)
	movwf	((c:3945))^0f00h,c	;volatile
	line	311
	
i2l3933:
	clrf	((c:i2USBDeviceInit@i))^00h,c
	line	313
	
i2l3939:
	movf	((c:i2USBDeviceInit@i))^00h,c,w
	mullw	04h
	movlw	low(1024)
	addwf	(prodl)^0f00h,c,w
	movwf	c:fsr2l
	movlw	high(1024)
	addwfc	prod+1,w
	movwf	1+c:fsr2l
	clrf	postinc2,c
	clrf	postinc2,c
	clrf	postinc2,c
	clrf	postdec2,c

	line	311
	
i2l3941:
	incf	((c:i2USBDeviceInit@i))^00h,c
	
i2l3943:
		movlw	0Ch-1
	cpfsgt	((c:i2USBDeviceInit@i))^00h,c
	goto	i2u290_41
	goto	i2u290_40

i2u290_41:
	goto	i2l3939
i2u290_40:
	
i2l334:
	line	317
	bsf	((c:3949))^0f00h,c,6	;volatile
	line	320
	clrf	((c:3950))^0f00h,c	;volatile
	line	323
	bcf	((c:3949))^0f00h,c,4	;volatile
	line	326
	bcf	((c:3949))^0f00h,c,6	;volatile
	line	331
	
i2l3945:
	bcf	(0+(3/8)+(c:3944))^0f00h,c,(3)&7	;volatile
	line	333
	
i2l3947:
	clrf	(0+((c:_inPipes)+02h))^00h,c	;volatile
	line	334
	
i2l3949:
	clrf	(0+((c:_outPipes)+02h))^00h,c	;volatile
	line	335
	
i2l3951:
	clrf	(1+((c:_outPipes)+03h))^00h,c	;volatile
	movlw	low(0)
	movwf	(0+((c:_outPipes)+03h))^00h,c	;volatile
	line	336
	
i2l3953:
	btfsc	((c:3944))^0f00h,c,3	;volatile
	goto	i2u291_41
	goto	i2u291_40
i2u291_41:
	goto	i2l3945
i2u291_40:
	line	340
	
i2l3955:
	movlw	low(01h)
	movwf	((c:_USBStatusStageEnabledFlag1))^00h,c	;volatile
	line	341
	movlw	low(01h)
	movwf	((c:_USBStatusStageEnabledFlag2))^00h,c	;volatile
	line	343
	
i2l3957:
	clrf	((c:_USBDeferINDataStagePackets))^00h,c	;volatile
	line	344
	
i2l3959:
	clrf	((c:_USBDeferOUTDataStagePackets))^00h,c	;volatile
	line	345
	
i2l3961:
	clrf	((c:_USBBusIsSuspended))^00h,c	;volatile
	line	349
	
i2l3963:
	clrf	((c:i2USBDeviceInit@i))^00h,c
	line	351
	
i2l3969:
	movf	((c:i2USBDeviceInit@i))^00h,c,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryIn)
	movwf	fsr2l
	clrf	fsr2h
	clrf	postinc2
	clrf	postdec2
	line	352
	movf	((c:i2USBDeviceInit@i))^00h,c,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryOut)
	movwf	fsr2l
	clrf	fsr2h
	clrf	postinc2
	clrf	postdec2
	line	353
	
i2l3971:
	movf	((c:i2USBDeviceInit@i))^00h,c,w
	addlw	low(_ep_data_in)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	354
	
i2l3973:
	movf	((c:i2USBDeviceInit@i))^00h,c,w
	addlw	low(_ep_data_out)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	349
	
i2l3975:
	incf	((c:i2USBDeviceInit@i))^00h,c
	
i2l3977:
		movlw	03h-1
	cpfsgt	((c:i2USBDeviceInit@i))^00h,c
	goto	i2u292_41
	goto	i2u292_40

i2u292_41:
	goto	i2l3969
i2u292_40:
	line	358
	
i2l3979:
		movlw	low(1024+08h)
	movwf	((c:_pBDTEntryIn))^00h,c
	movlw	high(1024+08h)
	movwf	((c:_pBDTEntryIn+1))^00h,c

	line	360
	
i2l3981:
	movlw	low(016h)
	movwf	((c:3952))^0f00h,c	;volatile
	line	362
	
i2l3983:
	movlw	high(1072)
	movlb	4	; () banked
	movwf	(1+(1024+02h))&0ffh	;volatile
	movlw	low(1072)
	movwf	(0+(1024+02h))&0ffh	;volatile
	line	363
	
i2l3985:; BSR set to: 4

	movlw	low(020h)
	movwf	(0+(1024+01h))&0ffh	;volatile
	line	364
	
i2l3987:; BSR set to: 4

	movlw	low(04h)
	movwf	((1024))&0ffh	;volatile
	line	365
	
i2l3989:; BSR set to: 4

	bsf	(0+(7/8)+(1024))&0ffh,(7)&7	;volatile
	line	368
	
i2l3991:; BSR set to: 4

	clrf	((c:_USBActiveConfiguration))^00h,c	;volatile
	line	370
	
i2l3993:; BSR set to: 4

	movlw	low(0)
	movlb	0	; () banked
	movwf	((_USB1msTickCount))&0ffh	;volatile
	movlw	high(0)
	movwf	((_USB1msTickCount+1))&0ffh	;volatile
	movlw	low highword(0)
	movwf	((_USB1msTickCount+2))&0ffh	;volatile
	movlw	high highword(0)
	movwf	((_USB1msTickCount+3))&0ffh	;volatile
	line	371
	
i2l3995:; BSR set to: 0

	clrf	((_USBTicksSinceSuspendEnd))&0ffh	;volatile
	line	374
	
i2l3997:; BSR set to: 0

	clrf	((c:_USBDeviceState))^00h,c	;volatile
	line	375
	
i2l339:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_ofi2_USBDeviceInit
	__end_ofi2_USBDeviceInit:
	signat	i2_USBDeviceInit,89
	global	_USBWakeFromSuspend

;; *************** function _USBWakeFromSuspend *****************
;; Defined at:
;;		line 2309 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_USER_USB_CALLBACK_EVENT_HANDLER
;; This function is called by:
;;		_USBDeviceTasks
;; This function uses a non-reentrant model
;;
psect	text25,class=CODE,space=0,reloc=2,group=0
	line	2309
global __ptext25
__ptext25:
psect	text25
	file	"usb_device.c"
	line	2309
	
_USBWakeFromSuspend:; BSR set to: 0

;incstack = 0
	callstack 21
	line	2311
	
i2l3855:
	clrf	((c:_USBBusIsSuspended))^00h,c	;volatile
	line	2317
	
i2l3857:
	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event+1))^00h,c
	movlw	low(074h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event))^00h,c
		movlw	low(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata))^00h,c
	movlw	high(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata+1))^00h,c

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size+1))^00h,c
	movlw	low(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size))^00h,c
	call	_USER_USB_CALLBACK_EVENT_HANDLER	;wreg free
	line	2324
	
i2l3859:
	bcf	((c:3949))^0f00h,c,1	;volatile
	line	2329
	
i2l3861:
	bcf	((c:3945))^0f00h,c,2	;volatile
	line	2347
	goto	i2l3865
	line	2350
	
i2l3863:
	bcf	(0+(2/8)+(c:3944))^0f00h,c,(2)&7	;volatile
	line	2347
	
i2l3865:
	btfsc	((c:3944))^0f00h,c,2	;volatile
	goto	i2u281_41
	goto	i2u281_40
i2u281_41:
	goto	i2l3863
i2u281_40:
	
i2l505:
	line	2353
	movlb	0	; () banked
	clrf	((_USBTicksSinceSuspendEnd))&0ffh	;volatile
	line	2355
	
i2l506:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_USBWakeFromSuspend
	__end_of_USBWakeFromSuspend:
	signat	_USBWakeFromSuspend,89
	global	_USBSuspend

;; *************** function _USBSuspend *****************
;; Defined at:
;;		line 2251 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_USER_USB_CALLBACK_EVENT_HANDLER
;; This function is called by:
;;		_USBDeviceTasks
;; This function uses a non-reentrant model
;;
psect	text26,class=CODE,space=0,reloc=2,group=0
	line	2251
global __ptext26
__ptext26:
psect	text26
	file	"usb_device.c"
	line	2251
	
_USBSuspend:; BSR set to: 0

;incstack = 0
	callstack 21
	line	2276
	
i2l3867:
	bsf	((c:3945))^0f00h,c,2	;volatile
	line	2277
	
i2l3869:
	bcf	(0+(4/8)+(c:3944))^0f00h,c,(4)&7	;volatile
	line	2280
	
i2l3871:
	bsf	((c:3949))^0f00h,c,1	;volatile
	line	2283
	
i2l3873:
	movlw	low(01h)
	movwf	((c:_USBBusIsSuspended))^00h,c	;volatile
	line	2284
	
i2l3875:
	movlb	0	; () banked
	clrf	((_USBTicksSinceSuspendEnd))&0ffh	;volatile
	line	2291
	
i2l3877:; BSR set to: 0

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event+1))^00h,c
	movlw	low(075h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event))^00h,c
		movlw	low(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata))^00h,c
	movlw	high(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata+1))^00h,c

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size+1))^00h,c
	movlw	low(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size))^00h,c
	call	_USER_USB_CALLBACK_EVENT_HANDLER	;wreg free
	line	2292
	
i2l500:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBSuspend
	__end_of_USBSuspend:
	signat	_USBSuspend,89
	global	_USBStallHandler

;; *************** function _USBStallHandler *****************
;; Defined at:
;;		line 2208 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_USBDeviceTasks
;; This function uses a non-reentrant model
;;
psect	text27,class=CODE,space=0,reloc=2,group=0
	line	2208
global __ptext27
__ptext27:
psect	text27
	file	"usb_device.c"
	line	2208
	
_USBStallHandler:
;incstack = 0
	callstack 22
	line	2220
	
i2l3889:
	btfss	((c:3952))^0f00h,c,0	;volatile
	goto	i2u284_41
	goto	i2u284_40
i2u284_41:
	goto	i2l495
i2u284_40:
	line	2223
	
i2l3891:
	movff	(c:_pBDTEntryEP0OutCurrent),fsr2l
	movff	(c:_pBDTEntryEP0OutCurrent+1),fsr2h
	movlw	128
	xorwf	postinc2,w
	btfss	status,2
	goto	i2u285_41
	goto	i2u285_40

i2u285_41:
	goto	i2l3899
i2u285_40:
	
i2l3893:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	132
	xorwf	postinc2,w
	btfss	status,2
	goto	i2u286_41
	goto	i2u286_40

i2u286_41:
	goto	i2l3899
i2u286_40:
	line	2226
	
i2l3895:
	movff	(c:_pBDTEntryEP0OutCurrent),fsr2l
	movff	(c:_pBDTEntryEP0OutCurrent+1),fsr2h
	movlw	low(0Ch)
	movwf	indf2
	line	2227
	
i2l3897:
	movff	(c:_pBDTEntryEP0OutCurrent),fsr2l
	movff	(c:_pBDTEntryEP0OutCurrent+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	2229
	
i2l3899:
	bcf	((c:3952))^0f00h,c,0	;volatile
	line	2230
	
i2l495:
	line	2232
	bcf	(0+(5/8)+(c:3944))^0f00h,c,(5)&7	;volatile
	line	2233
	
i2l497:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBStallHandler
	__end_of_USBStallHandler:
	signat	_USBStallHandler,89
	global	_USBIncrement1msInternalTimers

;; *************** function _USBIncrement1msInternalTimers *****************
;; Defined at:
;;		line 3031 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_USBDeviceTasks
;; This function uses a non-reentrant model
;;
psect	text28,class=CODE,space=0,reloc=2,group=0
	line	3031
global __ptext28
__ptext28:
psect	text28
	file	"usb_device.c"
	line	3031
	
_USBIncrement1msInternalTimers:
;incstack = 0
	callstack 22
	line	3039
	
i2l3879:
	movlw	low(01h)
	movlb	0	; () banked
	addwf	((_USB1msTickCount))&0ffh	;volatile
	movlw	0
	addwfc	((_USB1msTickCount+1))&0ffh	;volatile
	addwfc	((_USB1msTickCount+2))&0ffh	;volatile
	addwfc	((_USB1msTickCount+3))&0ffh	;volatile
	line	3040
	
i2l3881:; BSR set to: 0

	movf	((c:_USBBusIsSuspended))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u282_41
	goto	i2u282_40
i2u282_41:
	goto	i2l587
i2u282_40:
	line	3042
	
i2l3883:; BSR set to: 0

	incf	((_USBTicksSinceSuspendEnd))&0ffh	;volatile
	line	3044
	
i2l3885:; BSR set to: 0

	movf	((_USBTicksSinceSuspendEnd))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u283_41
	goto	i2u283_40
i2u283_41:
	goto	i2l587
i2u283_40:
	line	3046
	
i2l3887:; BSR set to: 0

	setf	((_USBTicksSinceSuspendEnd))&0ffh	;volatile
	line	3049
	
i2l587:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_USBIncrement1msInternalTimers
	__end_of_USBIncrement1msInternalTimers:
	signat	_USBIncrement1msInternalTimers,89
	global	_USBCtrlEPService

;; *************** function _USBCtrlEPService *****************
;; Defined at:
;;		line 2378 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 7
;; This function calls:
;;		_USBCtrlTrfInHandler
;;		_USBCtrlTrfOutHandler
;;		_USBCtrlTrfSetupHandler
;;		_memcpy
;; This function is called by:
;;		_USBDeviceTasks
;; This function uses a non-reentrant model
;;
psect	text29,class=CODE,space=0,reloc=2,group=0
	line	2378
global __ptext29
__ptext29:
psect	text29
	file	"usb_device.c"
	line	2378
	
_USBCtrlEPService:; BSR set to: 0

;incstack = 0
	callstack 15
	line	2384
	
i2l3901:
	movlw	low(02Dh)
	movwf	((c:_USBStatusStageTimeoutCounter))^00h,c	;volatile
	line	2388
	
i2l3903:
	movff	(c:_USTATcopy),??_USBCtrlEPService+0	;volatile
	movlw	0FDh
	andwf	(??_USBCtrlEPService+0)^00h,c
	btfss	status,2
	goto	i2u287_41
	goto	i2u287_40
i2u287_41:
	goto	i2l3919
i2u287_40:
	line	2392
	
i2l3905:
	movff	(c:_USTATcopy),??_USBCtrlEPService+0	;volatile
	bcf	status,0
	rrcf	(??_USBCtrlEPService+0)^00h,c

	movlw	03Fh
	andwf	(??_USBCtrlEPService+0)^00h,c
	movf	(??_USBCtrlEPService+0)^00h,c,w
	mullw	04h
	movlw	low(1024)
	addwf	(prodl)^0f00h,c,w
	movwf	((c:_pBDTEntryEP0OutCurrent))^00h,c
	movlw	high(1024)
	addwfc	prod+1,w
	movwf	1+((c:_pBDTEntryEP0OutCurrent))^00h,c
	line	2400
	
i2l3907:
		movff	(c:_pBDTEntryEP0OutCurrent),(c:_pBDTEntryEP0OutNext)
	movff	(c:_pBDTEntryEP0OutCurrent+1),(c:_pBDTEntryEP0OutNext+1)

	line	2402
	
i2l3909:
	movlw	04h
	xorwf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	movwf	((c:_pBDTEntryEP0OutNext))^00h,c
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	movwf	1+((c:_pBDTEntryEP0OutNext))^00h,c
	line	2405
	
i2l3911:
	movff	(c:_pBDTEntryEP0OutCurrent),fsr2l
	movff	(c:_pBDTEntryEP0OutCurrent+1),fsr2h
	rrcf	(c:indf2)^0f00h,c,w
	rrcf	wreg,f
	andlw	(1<<4)-1
	xorlw	0Dh
	btfss	status,2
	goto	i2u288_41
	goto	i2u288_40
i2u288_41:
	goto	i2l3917
i2u288_40:
	line	2411
	
i2l3913:
		movlw	low(1072)
	movwf	((c:memcpy@d1))^00h,c
	movlw	high(1072)
	movwf	((c:memcpy@d1+1))^00h,c

	lfsr	2,02h
	movf	((c:_pBDTEntryEP0OutCurrent))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutCurrent+1))^00h,c,w
	addwfc	fsr2h
	movff	postinc2,(c:memcpy@s1)
	movff	postdec2,(c:memcpy@s1+1)
	clrf	((c:memcpy@n+1))^00h,c
	movlw	low(08h)
	movwf	((c:memcpy@n))^00h,c
	call	_memcpy	;wreg free
	line	2414
	
i2l3915:
	call	_USBCtrlTrfSetupHandler	;wreg free
	line	2415
	goto	i2l514
	line	2419
	
i2l3917:
	call	_USBCtrlTrfOutHandler	;wreg free
	goto	i2l514
	line	2422
	
i2l3919:
	movf	((c:_USTATcopy))^00h,c,w	;volatile
	andlw	low(0FDh)
	xorlw	04h
	btfss	status,2
	goto	i2u289_41
	goto	i2u289_40
i2u289_41:
	goto	i2l514
i2u289_40:
	line	2426
	
i2l3921:
	call	_USBCtrlTrfInHandler	;wreg free
	line	2429
	
i2l514:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBCtrlEPService
	__end_of_USBCtrlEPService:
	signat	_USBCtrlEPService,89
	global	_memcpy

;; *************** function _memcpy *****************
;; Defined at:
;;		line 4 in file "D:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\memcpy.c"
;; Parameters:    Size  Location     Type
;;  d1              2    0[COMRAM] PTR void 
;;		 -> SetupPkt(8), 
;;  s1              2    2[COMRAM] PTR const void 
;;		 -> CtrlTrfData(32), RAM(2047), SetupPkt(8), 
;;  n               2    4[COMRAM] unsigned int 
;; Auto vars:     Size  Location     Type
;;  s               2    8[COMRAM] PTR const unsigned char 
;;		 -> CtrlTrfData(32), RAM(2047), SetupPkt(8), 
;;  d               2    6[COMRAM] PTR unsigned char 
;;		 -> SetupPkt(8), 
;;  tmp             1   10[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[COMRAM] PTR void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         6       0       0       0       0       0       0       0       0       0
;;      Locals:         5       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:        11       0       0       0       0       0       0       0       0       0
;;Total ram usage:       11 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_USBCtrlEPService
;; This function uses a non-reentrant model
;;
psect	text30,class=CODE,space=0,reloc=2,group=2
	file	"D:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\memcpy.c"
	line	4
global __ptext30
__ptext30:
psect	text30
	file	"D:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\memcpy.c"
	line	4
	
_memcpy:
;incstack = 0
	callstack 21
	line	11
	
i2l3737:
		movff	(c:memcpy@s1),(c:memcpy@s)
	movff	(c:memcpy@s1+1),(c:memcpy@s+1)

	line	12
		movff	(c:memcpy@d1),(c:memcpy@d)
	movff	(c:memcpy@d1+1),(c:memcpy@d+1)

	line	13
	goto	i2l3747
	line	14
	
i2l3739:
	movff	(c:memcpy@s),fsr2l
	movff	(c:memcpy@s+1),fsr2h
	movf	indf2,w
	movwf	((c:memcpy@tmp))^00h,c
	
i2l3741:
	infsnz	((c:memcpy@s))^00h,c
	incf	((c:memcpy@s+1))^00h,c
	line	15
	
i2l3743:
	movff	(c:memcpy@d),fsr2l
	movff	(c:memcpy@d+1),fsr2h
	movff	(c:memcpy@tmp),indf2

	
i2l3745:
	infsnz	((c:memcpy@d))^00h,c
	incf	((c:memcpy@d+1))^00h,c
	line	13
	
i2l3747:
	decf	((c:memcpy@n))^00h,c
	btfss	status,0
	decf	((c:memcpy@n+1))^00h,c
		incf	((c:memcpy@n))^00h,c,w
	bnz	i2u269_41
	incf	((c:memcpy@n+1))^00h,c,w
	btfss	status,2
	goto	i2u269_41
	goto	i2u269_40

i2u269_41:
	goto	i2l3739
i2u269_40:
	line	18
	
i2l1519:
	return	;funcret
	callstack 0
GLOBAL	__end_of_memcpy
	__end_of_memcpy:
	signat	_memcpy,12410
	global	_USBCtrlTrfSetupHandler

;; *************** function _USBCtrlTrfSetupHandler *****************
;; Defined at:
;;		line 2471 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 6
;; This function calls:
;;		_USBCheckStdRequest
;;		_USBCtrlEPServiceComplete
;;		_USER_USB_CALLBACK_EVENT_HANDLER
;; This function is called by:
;;		_USBCtrlEPService
;; This function uses a non-reentrant model
;;
psect	text31,class=CODE,space=0,reloc=2,group=0
	file	"usb_device.c"
	line	2471
global __ptext31
__ptext31:
psect	text31
	file	"usb_device.c"
	line	2471
	
_USBCtrlTrfSetupHandler:
;incstack = 0
	callstack 15
	line	2476
	
i2l3749:
	clrf	((c:_shortPacketStatus))^00h,c	;volatile
	line	2477
	clrf	((c:_USBDeferStatusStagePacket))^00h,c	;volatile
	line	2478
	clrf	((c:_USBDeferINDataStagePackets))^00h,c	;volatile
	line	2479
	clrf	((c:_USBDeferOUTDataStagePackets))^00h,c	;volatile
	line	2480
	clrf	((c:_BothEP0OutUOWNsSet))^00h,c	;volatile
	line	2481
	clrf	((c:_controlTransferState))^00h,c	;volatile
	line	2490
	
i2l3751:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	07Fh
	andwf	indf2
	line	2492
	
i2l3753:
	movlw	04h
	xorwf	((c:_pBDTEntryIn))^00h,c,w
	movwf	((c:_pBDTEntryIn))^00h,c
	movf	((c:_pBDTEntryIn+1))^00h,c,w
	movwf	1+((c:_pBDTEntryIn))^00h,c
	line	2493
	
i2l3755:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	07Fh
	andwf	indf2
	line	2494
	movlw	04h
	xorwf	((c:_pBDTEntryIn))^00h,c,w
	movwf	((c:_pBDTEntryIn))^00h,c
	movf	((c:_pBDTEntryIn+1))^00h,c,w
	movwf	1+((c:_pBDTEntryIn))^00h,c
	line	2495
	
i2l3757:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	07Fh
	andwf	indf2
	line	2497
	
i2l3759:
	clrf	(0+((c:_inPipes)+02h))^00h,c	;volatile
	line	2498
	
i2l3761:
	clrf	(1+((c:_inPipes)+03h))^00h,c	;volatile
	movlw	low(0)
	movwf	(0+((c:_inPipes)+03h))^00h,c	;volatile
	line	2499
	
i2l3763:
	clrf	(0+((c:_outPipes)+02h))^00h,c	;volatile
	line	2500
	
i2l3765:
	clrf	(1+((c:_outPipes)+03h))^00h,c	;volatile
	movlw	low(0)
	movwf	(0+((c:_outPipes)+03h))^00h,c	;volatile
	line	2506
	
i2l3767:
	call	_USBCheckStdRequest	;wreg free
	line	2507
	
i2l3769:
	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event+1))^00h,c
	movlw	low(03h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event))^00h,c
		movlw	low(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata))^00h,c
	movlw	high(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata+1))^00h,c

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size+1))^00h,c
	movlw	low(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size))^00h,c
	call	_USER_USB_CALLBACK_EVENT_HANDLER	;wreg free
	line	2520
	
i2l3771:
	call	_USBCtrlEPServiceComplete	;wreg free
	line	2521
	
i2l517:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBCtrlTrfSetupHandler
	__end_of_USBCtrlTrfSetupHandler:
	signat	_USBCtrlTrfSetupHandler,89
	global	_USBCtrlEPServiceComplete

;; *************** function _USBCtrlEPServiceComplete *****************
;; Defined at:
;;		line 1622 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		_USBCtrlEPAllowDataStage
;;		_USBCtrlEPAllowStatusStage
;; This function is called by:
;;		_USBCtrlTrfSetupHandler
;; This function uses a non-reentrant model
;;
psect	text32,class=CODE,space=0,reloc=2,group=0
	line	1622
global __ptext32
__ptext32:
psect	text32
	file	"usb_device.c"
	line	1622
	
_USBCtrlEPServiceComplete:
;incstack = 0
	callstack 18
	line	1628
	
i2l3565:
	bcf	((c:3949))^0f00h,c,4	;volatile
	line	1634
	btfsc	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	goto	i2u254_41
	goto	i2u254_40
i2u254_41:
	goto	i2l419
i2u254_40:
	line	1636
	
i2l3567:
	btfss	(0+((c:_outPipes)+02h))^00h,c,7	;volatile
	goto	i2u255_41
	goto	i2u255_40
i2u255_41:
	goto	i2l3577
i2u255_40:
	line	1638
	
i2l3569:
	movlw	low(02h)
	movwf	((c:_controlTransferState))^00h,c	;volatile
	line	1649
	movf	((c:_USBDeferOUTDataStagePackets))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u256_41
	goto	i2u256_40
i2u256_41:
	goto	i2l3573
i2u256_40:
	line	1651
	
i2l3571:
	call	_USBCtrlEPAllowDataStage	;wreg free
	line	1656
	
i2l3573:
	clrf	((c:_USBStatusStageEnabledFlag2))^00h,c	;volatile
	line	1657
	
i2l3575:
	clrf	((c:_USBStatusStageEnabledFlag1))^00h,c	;volatile
	line	1658
	goto	i2l429
	line	1665
	
i2l3577:
	lfsr	2,01h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(020h)
	movwf	indf2
	line	1666
	lfsr	2,02h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(1072)
	movwf	postinc2,c
	movlw	high(1072)
	movwf	postdec2,c
	line	1667
	
i2l3579:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	low(0Ch)
	movwf	indf2
	line	1668
	
i2l3581:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	1669
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	low(04h)
	movwf	indf2
	line	1670
	
i2l3583:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	goto	i2l429
	line	1673
	
i2l419:
	line	1675
	movlb	4	; () banked
	btfss	((1072))&0ffh,7	;volatile
	goto	i2u257_41
	goto	i2u257_40
i2u257_41:
	goto	i2l3597
i2u257_40:
	line	1677
	
i2l3585:; BSR set to: 4

	movlw	low(01h)
	movwf	((c:_controlTransferState))^00h,c	;volatile
	line	1691
	movf	((c:_USBDeferINDataStagePackets))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u258_41
	goto	i2u258_40
i2u258_41:
	goto	i2l3589
i2u258_40:
	line	1693
	
i2l3587:; BSR set to: 4

	call	_USBCtrlEPAllowDataStage	;wreg free
	line	1716
	
i2l3589:
	clrf	((c:_USBStatusStageEnabledFlag2))^00h,c	;volatile
	line	1717
	
i2l3591:
	clrf	((c:_USBStatusStageEnabledFlag1))^00h,c	;volatile
	line	1718
	
i2l3593:
	movf	((c:_USBDeferStatusStagePacket))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u259_41
	goto	i2u259_40
i2u259_41:
	goto	i2l429
i2u259_40:
	line	1720
	
i2l3595:
	call	_USBCtrlEPAllowStatusStage	;wreg free
	goto	i2l429
	line	1735
	
i2l3597:; BSR set to: 4

	movlw	low(02h)
	movwf	((c:_controlTransferState))^00h,c	;volatile
	line	1738
	
i2l3599:; BSR set to: 4

	lfsr	2,01h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(020h)
	movwf	indf2
	line	1739
	
i2l3601:; BSR set to: 4

	lfsr	2,02h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(1072)
	movwf	postinc2,c
	movlw	high(1072)
	movwf	postdec2,c
	line	1740
	
i2l3603:; BSR set to: 4

	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	low(04h)
	movwf	indf2
	line	1741
	
i2l3605:; BSR set to: 4

	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	1744
	
i2l3607:; BSR set to: 4

	clrf	((c:_USBStatusStageEnabledFlag2))^00h,c	;volatile
	line	1745
	
i2l3609:; BSR set to: 4

	clrf	((c:_USBStatusStageEnabledFlag1))^00h,c	;volatile
	line	1746
	
i2l3611:; BSR set to: 4

	movf	((c:_USBDeferStatusStagePacket))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u260_41
	goto	i2u260_40
i2u260_41:
	goto	i2l429
i2u260_40:
	goto	i2l3595
	line	1754
	
i2l429:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBCtrlEPServiceComplete
	__end_of_USBCtrlEPServiceComplete:
	signat	_USBCtrlEPServiceComplete,89
	global	_USBCtrlEPAllowDataStage

;; *************** function _USBCtrlEPAllowDataStage *****************
;; Defined at:
;;		line 1494 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_USBCtrlTrfTxService
;; This function is called by:
;;		_USBCtrlEPServiceComplete
;; This function uses a non-reentrant model
;;
psect	text33,class=CODE,space=0,reloc=2,group=0
	line	1494
global __ptext33
__ptext33:
psect	text33
	file	"usb_device.c"
	line	1494
	
_USBCtrlEPAllowDataStage:
;incstack = 0
	callstack 18
	line	1496
	
i2l3345:
	clrf	((c:_USBDeferINDataStagePackets))^00h,c	;volatile
	line	1497
	clrf	((c:_USBDeferOUTDataStagePackets))^00h,c	;volatile
	line	1499
	
i2l3347:
		movlw	2
	xorwf	((c:_controlTransferState))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u218_41
	goto	i2u218_40

i2u218_41:
	goto	i2l3355
i2u218_40:
	line	1502
	
i2l3349:
	lfsr	2,01h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(020h)
	movwf	indf2
	line	1503
	lfsr	2,02h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(1104)
	movwf	postinc2,c
	movlw	high(1104)
	movwf	postdec2,c
	line	1504
	
i2l3351:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	low(048h)
	movwf	indf2
	line	1505
	
i2l3353:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	1506
	goto	i2l411
	line	1511
	
i2l3355:
		movf	(0+((c:_inPipes)+03h))^00h,c,w	;volatile
	movlb	4	; () banked
	subwf	(0+(1072+06h))&0ffh,w	;volatile
	movf	(1+((c:_inPipes)+03h))^00h,c,w	;volatile
	subwfb	(1+(1072+06h))&0ffh,w	;volatile
	btfsc	status,0
	goto	i2u219_41
	goto	i2u219_40

i2u219_41:
	goto	i2l3359
i2u219_40:
	line	1513
	
i2l3357:; BSR set to: 4

	movff	0+(1072+06h),0+((c:_inPipes)+03h)	;volatile
	movff	1+(1072+06h),1+((c:_inPipes)+03h)	;volatile
	line	1515
	
i2l3359:; BSR set to: 4

	call	_USBCtrlTrfTxService	;wreg free
	line	1520
	
i2l3361:
	lfsr	2,02h
	movf	((c:_pBDTEntryIn))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryIn+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(1104)
	movwf	postinc2,c
	movlw	high(1104)
	movwf	postdec2,c
	line	1521
	
i2l3363:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	low(048h)
	movwf	indf2
	line	1522
	
i2l3365:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	1524
	
i2l411:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBCtrlEPAllowDataStage
	__end_of_USBCtrlEPAllowDataStage:
	signat	_USBCtrlEPAllowDataStage,89
	global	_USBCheckStdRequest

;; *************** function _USBCheckStdRequest *****************
;; Defined at:
;;		line 2692 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 5
;; This function calls:
;;		_USBStdFeatureReqHandler
;;		_USBStdGetDscHandler
;;		_USBStdGetStatusHandler
;;		_USBStdSetCfgHandler
;;		_USER_USB_CALLBACK_EVENT_HANDLER
;; This function is called by:
;;		_USBCtrlTrfSetupHandler
;; This function uses a non-reentrant model
;;
psect	text34,class=CODE,space=0,reloc=2,group=0
	line	2692
global __ptext34
__ptext34:
psect	text34
	file	"usb_device.c"
	line	2692
	
_USBCheckStdRequest:
;incstack = 0
	callstack 15
	line	2694
	
i2l3659:
	movlb	4	; () banked
	swapf	((1072))&0ffh,w	;volatile
	rrcf	wreg,f
	andlw	(1<<2)-1
	iorlw	0
	btfsc	status,2
	goto	i2u266_41
	goto	i2u266_40
i2u266_41:
	goto	i2l3695
i2u266_40:
	goto	i2l542
	line	2698
	
i2l544:; BSR set to: 4

	line	2699
	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	2700
	
i2l3663:; BSR set to: 4

	movlw	low(08h)
	movwf	((c:_USBDeviceState))^00h,c	;volatile
	line	2702
	goto	i2l542
	line	2704
	
i2l3665:; BSR set to: 4

	call	_USBStdGetDscHandler	;wreg free
	line	2705
	goto	i2l542
	line	2707
	
i2l3667:; BSR set to: 4

	call	_USBStdSetCfgHandler	;wreg free
	line	2708
	goto	i2l542
	line	2710
	
i2l3669:; BSR set to: 4

		movlw	low(_USBActiveConfiguration)
	movwf	((c:_inPipes))^00h,c	;volatile
	clrf	((c:_inPipes+1))^00h,c	;volatile

	line	2711
	
i2l3671:; BSR set to: 4

	bsf	(0+((c:_inPipes)+02h))^00h,c,0	;volatile
	line	2712
	
i2l3673:; BSR set to: 4

	movlw	low(01h)
	movwf	(0+((c:_inPipes)+03h))^00h,c	;volatile
	line	2713
	
i2l3675:; BSR set to: 4

	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	2714
	goto	i2l542
	line	2716
	
i2l3677:; BSR set to: 4

	call	_USBStdGetStatusHandler	;wreg free
	line	2717
	goto	i2l542
	line	2720
	
i2l3679:; BSR set to: 4

	call	_USBStdFeatureReqHandler	;wreg free
	line	2721
	goto	i2l542
	line	2723
	
i2l3681:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	addlw	low(_USBAlternateInterface)
	movwf	(??_USBCheckStdRequest+0)^00h,c
		movff	(??_USBCheckStdRequest+0),(c:_inPipes)	;volatile
	clrf	((c:_inPipes+1))^00h,c	;volatile

	line	2724
	
i2l3683:; BSR set to: 4

	bsf	(0+((c:_inPipes)+02h))^00h,c,0	;volatile
	line	2725
	
i2l3685:; BSR set to: 4

	movlw	low(01h)
	movwf	(0+((c:_inPipes)+03h))^00h,c	;volatile
	line	2726
	
i2l3687:; BSR set to: 4

	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	2727
	goto	i2l542
	line	2728
	
i2l553:; BSR set to: 4

	line	2729
	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	2730
	
i2l3689:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	addlw	low(_USBAlternateInterface)
	movwf	fsr2l
	clrf	fsr2h
	movff	0+(1072+02h),indf2	;volatile

	line	2731
	goto	i2l542
	line	2733
	
i2l3691:; BSR set to: 4

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event+1))^00h,c
	movlw	low(02h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event))^00h,c
		movlw	low(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata))^00h,c
	movlw	high(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata+1))^00h,c

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size+1))^00h,c
	movlw	low(0)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size))^00h,c
	call	_USER_USB_CALLBACK_EVENT_HANDLER	;wreg free
	line	2734
	goto	i2l542
	line	2696
	
i2l3695:; BSR set to: 4

	movf	(0+(1072+01h))&0ffh,w	;volatile
	; Switch size 1, requested type "simple"
; Number of cases is 11, Range of values is 0 to 12
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           34    18 (average)
;	Chosen strategy is simple_byte

	xorlw	0^0	; case 0
	skipnz
	goto	i2l3677
	xorlw	1^0	; case 1
	skipnz
	goto	i2l3679
	xorlw	3^1	; case 3
	skipnz
	goto	i2l3679
	xorlw	5^3	; case 5
	skipnz
	goto	i2l544
	xorlw	6^5	; case 6
	skipnz
	goto	i2l3665
	xorlw	7^6	; case 7
	skipnz
	goto	i2l3691
	xorlw	8^7	; case 8
	skipnz
	goto	i2l3669
	xorlw	9^8	; case 9
	skipnz
	goto	i2l3667
	xorlw	10^9	; case 10
	skipnz
	goto	i2l3681
	xorlw	11^10	; case 11
	skipnz
	goto	i2l553
	xorlw	12^11	; case 12
	skipnz
	goto	i2l542
	goto	i2l542

	line	2739
	
i2l542:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBCheckStdRequest
	__end_of_USBCheckStdRequest:
	signat	_USBCheckStdRequest,89
	global	_USBStdSetCfgHandler

;; *************** function _USBStdSetCfgHandler *****************
;; Defined at:
;;		line 1974 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1   22[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_USER_USB_CALLBACK_EVENT_HANDLER
;;		i2_memset
;; This function is called by:
;;		_USBCheckStdRequest
;; This function uses a non-reentrant model
;;
psect	text35,class=CODE,space=0,reloc=2,group=0
	line	1974
global __ptext35
__ptext35:
psect	text35
	file	"usb_device.c"
	line	1974
	
_USBStdSetCfgHandler:
;incstack = 0
	callstack 18
	line	1979
	
i2l3367:
	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	1982
	
i2l3369:
		movlw	low(3953)
	movwf	((c:i2memset@dest))^00h,c
	movlw	high(3953)
	movwf	((c:i2memset@dest+1))^00h,c

	clrf	((c:i2memset@c+1))^00h,c
	movlw	low(0)
	movwf	((c:i2memset@c))^00h,c
	clrf	((c:i2memset@n+1))^00h,c
	movlw	low(02h)
	movwf	((c:i2memset@n))^00h,c
	call	i2_memset	;wreg free
	line	1985
		movlw	low(1024)
	movwf	((c:i2memset@dest))^00h,c
	movlw	high(1024)
	movwf	((c:i2memset@dest+1))^00h,c

	clrf	((c:i2memset@c+1))^00h,c
	movlw	low(0)
	movwf	((c:i2memset@c))^00h,c
	clrf	((c:i2memset@n+1))^00h,c
	movlw	low(030h)
	movwf	((c:i2memset@n))^00h,c
	call	i2_memset	;wreg free
	line	1988
	
i2l3371:
	bsf	((c:3949))^0f00h,c,6	;volatile
	line	1993
	
i2l3373:
	clrf	((c:USBStdSetCfgHandler@i))^00h,c
	line	1995
	
i2l3379:
	movf	((c:USBStdSetCfgHandler@i))^00h,c,w
	addlw	low(_ep_data_in)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	1996
	movf	((c:USBStdSetCfgHandler@i))^00h,c,w
	addlw	low(_ep_data_out)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	1993
	
i2l3381:
	incf	((c:USBStdSetCfgHandler@i))^00h,c
	
i2l3383:
		movlw	03h-1
	cpfsgt	((c:USBStdSetCfgHandler@i))^00h,c
	goto	i2u220_41
	goto	i2u220_40

i2u220_41:
	goto	i2l3379
i2u220_40:
	line	2000
	
i2l3385:
		movlw	low(_USBAlternateInterface)
	movwf	((c:i2memset@dest))^00h,c
	clrf	((c:i2memset@dest+1))^00h,c

	clrf	((c:i2memset@c+1))^00h,c
	movlw	low(0)
	movwf	((c:i2memset@c))^00h,c
	clrf	((c:i2memset@n+1))^00h,c
	movlw	low(02h)
	movwf	((c:i2memset@n))^00h,c
	call	i2_memset	;wreg free
	line	2003
	
i2l3387:
	bcf	((c:3949))^0f00h,c,6	;volatile
	line	2005
	
i2l3389:
		movlw	low(1024+08h)
	movwf	((c:_pBDTEntryIn))^00h,c
	movlw	high(1024+08h)
	movwf	((c:_pBDTEntryIn+1))^00h,c

	line	2008
	
i2l3391:
		movlw	low(1024)
	movwf	((c:_pBDTEntryEP0OutCurrent))^00h,c
	movlw	high(1024)
	movwf	((c:_pBDTEntryEP0OutCurrent+1))^00h,c

	line	2009
	
i2l3393:
		movff	(c:_pBDTEntryEP0OutCurrent),(c:_pBDTEntryEP0OutNext)
	movff	(c:_pBDTEntryEP0OutCurrent+1),(c:_pBDTEntryEP0OutNext+1)

	line	2012
	
i2l3395:
	movff	0+(1072+02h),(c:_USBActiveConfiguration)	;volatile
	line	2015
	
i2l3397:
	movf	((c:_USBActiveConfiguration))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u221_41
	goto	i2u221_40
i2u221_41:
	goto	i2l3401
i2u221_40:
	line	2018
	
i2l3399:
	movlw	low(010h)
	movwf	((c:_USBDeviceState))^00h,c	;volatile
	line	2019
	goto	i2l464
	line	2023
	
i2l3401:
	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event+1))^00h,c
	movlw	low(01h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event))^00h,c
		movlw	low(_USBActiveConfiguration)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata))^00h,c
	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@pdata+1))^00h,c

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size+1))^00h,c
	movlw	low(01h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size))^00h,c
	call	_USER_USB_CALLBACK_EVENT_HANDLER	;wreg free
	line	2028
	
i2l3403:
	movlw	low(020h)
	movwf	((c:_USBDeviceState))^00h,c	;volatile
	line	2030
	
i2l464:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBStdSetCfgHandler
	__end_of_USBStdSetCfgHandler:
	signat	_USBStdSetCfgHandler,89
	global	i2_memset

;; *************** function i2_memset *****************
;; Defined at:
;;		line 3 in file "D:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\memset.c"
;; Parameters:    Size  Location     Type
;;  dest            2    0[COMRAM] PTR void 
;;		 -> USBAlternateInterface(2), BDT(48), UEP1(1), 
;;  c               2    2[COMRAM] int 
;;  n               2    4[COMRAM] unsigned int 
;; Auto vars:     Size  Location     Type
;;  p               2    6[COMRAM] PTR unsigned char 
;;		 -> USBAlternateInterface(2), BDT(48), UEP1(1), 
;; Return value:  Size  Location     Type
;;                  2    0[COMRAM] PTR void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         6       0       0       0       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         8       0       0       0       0       0       0       0       0       0
;;Total ram usage:        8 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_USBStdSetCfgHandler
;;		i2_USBDeviceInit
;; This function uses a non-reentrant model
;;
psect	text36,class=CODE,space=0,reloc=2,group=0
	file	"D:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\memset.c"
	line	3
global __ptext36
__ptext36:
psect	text36
	file	"D:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\memset.c"
	line	3
	
i2_memset:
;incstack = 0
	callstack 18
	line	5
	
i2l3305:
		movff	(c:i2memset@dest),(c:i2memset@p)
	movff	(c:i2memset@dest+1),(c:i2memset@p+1)

	line	6
	goto	i2l3311
	line	7
	
i2l3307:
	movff	(c:i2memset@p),fsr2l
	movff	(c:i2memset@p+1),fsr2h
	movff	(c:i2memset@c),indf2

	
i2l3309:
	infsnz	((c:i2memset@p))^00h,c
	incf	((c:i2memset@p+1))^00h,c
	line	6
	
i2l3311:
	decf	((c:i2memset@n))^00h,c
	btfss	status,0
	decf	((c:i2memset@n+1))^00h,c
		incf	((c:i2memset@n))^00h,c,w
	bnz	i2u213_41
	incf	((c:i2memset@n+1))^00h,c,w
	btfss	status,2
	goto	i2u213_41
	goto	i2u213_40

i2u213_41:
	goto	i2l3307
i2u213_40:
	line	10
	
i2l1525:
	return	;funcret
	callstack 0
GLOBAL	__end_ofi2_memset
	__end_ofi2_memset:
	signat	i2_memset,12378
	global	_USBStdGetStatusHandler

;; *************** function _USBStdGetStatusHandler *****************
;; Defined at:
;;		line 2135 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  p               2    0[COMRAM] PTR struct __BDT
;;		 -> RAM(2047), BDT(48), NULL(0), 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_USBCheckStdRequest
;; This function uses a non-reentrant model
;;
psect	text37,class=CODE,space=0,reloc=2,group=0
	file	"usb_device.c"
	line	2135
global __ptext37
__ptext37:
psect	text37
	file	"usb_device.c"
	line	2135
	
_USBStdGetStatusHandler:
;incstack = 0
	callstack 19
	line	2137
	
i2l3431:
	movlb	4	; () banked
	clrf	((1104))&0ffh	;volatile
	line	2138
	clrf	(0+(1104+01h))&0ffh	;volatile
	line	2140
	goto	i2l3451
	line	2142
	
i2l482:; BSR set to: 4

	line	2143
	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	2153
	
i2l3435:; BSR set to: 4

		decf	((c:_RemoteWakeup))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u228_41
	goto	i2u228_40

i2u228_41:
	goto	i2l485
i2u228_40:
	line	2155
	
i2l3437:; BSR set to: 4

	bsf	(0+(1/8)+(1104))&0ffh,(1)&7	;volatile
	goto	i2l485
	line	2158
	
i2l486:; BSR set to: 4

	line	2159
	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	2160
	goto	i2l485
	line	2161
	
i2l487:; BSR set to: 4

	line	2162
	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	2169
	btfsc	(0+(1072+04h))&0ffh,7	;volatile
	goto	i2u229_41
	goto	i2u229_40
i2u229_41:
	goto	i2l3441
i2u229_40:
	line	2171
	
i2l3439:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryOut)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(c:USBStdGetStatusHandler@p)
	movff	postdec2,(c:USBStdGetStatusHandler@p+1)
	line	2172
	goto	i2l3443
	line	2175
	
i2l3441:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryIn)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(c:USBStdGetStatusHandler@p)
	movff	postdec2,(c:USBStdGetStatusHandler@p+1)
	line	2178
	
i2l3443:; BSR set to: 4

	movff	(c:USBStdGetStatusHandler@p),fsr2l
	movff	(c:USBStdGetStatusHandler@p+1),fsr2h
	btfss	c:indf2,7
	goto	i2u230_41
	goto	i2u230_40
i2u230_41:
	goto	i2l485
i2u230_40:
	
i2l3445:; BSR set to: 4

	movff	(c:USBStdGetStatusHandler@p),fsr2l
	movff	(c:USBStdGetStatusHandler@p+1),fsr2h
	btfss	c:indf2,2
	goto	i2u231_41
	goto	i2u231_40
i2u231_41:
	goto	i2l485
i2u231_40:
	line	2179
	
i2l3447:; BSR set to: 4

	movlw	low(01h)
	movwf	((1104))&0ffh	;volatile
	goto	i2l485
	line	2140
	
i2l3451:; BSR set to: 4

	movf	((1072))&0ffh,w	;volatile
	andlw	(1<<5)-1
	; Switch size 1, requested type "simple"
; Number of cases is 3, Range of values is 0 to 2
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           10     6 (average)
;	Chosen strategy is simple_byte

	xorlw	0^0	; case 0
	skipnz
	goto	i2l482
	xorlw	1^0	; case 1
	skipnz
	goto	i2l486
	xorlw	2^1	; case 2
	skipnz
	goto	i2l487
	goto	i2l485

	
i2l485:; BSR set to: 4

	line	2184
	btfss	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	goto	i2u232_41
	goto	i2u232_40
i2u232_41:
	goto	i2l492
i2u232_40:
	line	2186
	
i2l3453:; BSR set to: 4

		movlw	low(1104)
	movwf	((c:_inPipes))^00h,c	;volatile
	movlw	high(1104)
	movwf	((c:_inPipes+1))^00h,c	;volatile

	line	2187
	
i2l3455:; BSR set to: 4

	bsf	(0+((c:_inPipes)+02h))^00h,c,0	;volatile
	line	2188
	
i2l3457:; BSR set to: 4

	movlw	low(02h)
	movwf	(0+((c:_inPipes)+03h))^00h,c	;volatile
	line	2190
	
i2l492:; BSR set to: 4

	return	;funcret
	callstack 0
GLOBAL	__end_of_USBStdGetStatusHandler
	__end_of_USBStdGetStatusHandler:
	signat	_USBStdGetStatusHandler,89
	global	_USBStdGetDscHandler

;; *************** function _USBStdGetDscHandler *****************
;; Defined at:
;;		line 2049 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, status,2, status,0, tblptrl, tblptrh, tblptru
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_USBCheckStdRequest
;; This function uses a non-reentrant model
;;
psect	text38,class=CODE,space=0,reloc=2,group=0
	line	2049
global __ptext38
__ptext38:
psect	text38
	file	"usb_device.c"
	line	2049
	
_USBStdGetDscHandler:; BSR set to: 4

;incstack = 0
	callstack 19
	line	2051
	
i2l3405:
		movlw	128
	movlb	4	; () banked
	xorwf	((1072))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u222_41
	goto	i2u222_40

i2u222_41:
	goto	i2l478
i2u222_40:
	line	2053
	
i2l3407:; BSR set to: 4

	movlw	low(0C0h)
	movwf	(0+((c:_inPipes)+02h))^00h,c	;volatile
	line	2055
	goto	i2l3429
	line	2061
	
i2l3409:; BSR set to: 4

		movlw	low(_device_dsc)
	movwf	((c:_inPipes))^00h,c	;volatile
	movf	((c:_inPipes))^00h,c,w	;volatile
	btfss	status,2
	movlw	high(__smallconst)
	movwf	((c:_inPipes+1))^00h,c	;volatile

	line	2063
	
i2l3411:; BSR set to: 4

	clrf	(1+((c:_inPipes)+03h))^00h,c	;volatile
	movlw	low(012h)
	movwf	(0+((c:_inPipes)+03h))^00h,c	;volatile
	line	2064
	goto	i2l478
	line	2069
	
i2l3413:; BSR set to: 4

	movf	(0+(1072+02h))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u223_41
	goto	i2u223_40
i2u223_41:
	goto	i2l472
i2u223_40:
	line	2074
	
i2l3415:; BSR set to: 4

	movf	(0+(1072+02h))&0ffh,w	;volatile
	addlw	low(_USB_CD_Ptr)
	movwf	(??_USBStdGetDscHandler+0)^00h,c
	movff	(??_USBStdGetDscHandler+0),tblptrl
	if	1	;There is more than 1 active tblptr byte
	global __smallconst
movlw	high(__smallconst)
	movwf	tblptrh
	endif
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	movlw	low highword(__smallconst)
	movwf	tblptru
	endif
	tblrd*+
	
	movff	tablat,(c:_inPipes)	;volatile
	global __smallconst
movlw	high(__smallconst)
	movwf	((c:_inPipes+1))^00h,c	;volatile

	line	2080
	
i2l3417:; BSR set to: 4

	movlw	02h
	addwf	((c:_inPipes))^00h,c,w	;volatile
	movwf	(??_USBStdGetDscHandler+0)^00h,c
	movlw	0
	addwfc	((c:_inPipes+1))^00h,c,w	;volatile
	movwf	(??_USBStdGetDscHandler+0+1)^00h,c
	movff	??_USBStdGetDscHandler+0,tblptrl
	movff	??_USBStdGetDscHandler+0+1,tblptrh
	clrf	tblptru
	
	movlw	high __ramtop-1
	cpfsgt	tblptrh
	bra	i2u224_47

	tblrd	*
	
	movf	tablat,w
	bra	i2u224_40
i2u224_47:
	movff	tblptrl,fsr1l
	movff	tblptrh,fsr1h
	movf	indf1,w
i2u224_40:
	movwf	(0+((c:_inPipes)+03h))^00h,c	;volatile
	line	2081
	
i2l3419:
	movlw	03h
	addwf	((c:_inPipes))^00h,c,w	;volatile
	movwf	(??_USBStdGetDscHandler+0)^00h,c
	movlw	0
	addwfc	((c:_inPipes+1))^00h,c,w	;volatile
	movwf	(??_USBStdGetDscHandler+0+1)^00h,c
	movff	??_USBStdGetDscHandler+0,tblptrl
	movff	??_USBStdGetDscHandler+0+1,tblptrh
	clrf	tblptru
	
	movlw	high __ramtop-1
	cpfsgt	tblptrh
	bra	i2u225_47

	tblrd	*
	
	movf	tablat,w
	bra	i2u225_40
i2u225_47:
	movff	tblptrl,fsr1l
	movff	tblptrh,fsr1h
	movf	indf1,w
i2u225_40:
	movwf	(0+((c:_inPipes)+04h))^00h,c	;volatile
	line	2082
	goto	i2l478
	line	2083
	
i2l472:; BSR set to: 4

	line	2085
	clrf	(0+((c:_inPipes)+02h))^00h,c	;volatile
	goto	i2l478
	line	2092
	
i2l3421:; BSR set to: 4

		movlw	03h-0
	cpfslt	(0+(1072+02h))&0ffh	;volatile
	goto	i2u226_41
	goto	i2u226_40

i2u226_41:
	goto	i2l475
i2u226_40:
	line	2095
	
i2l3423:; BSR set to: 4

	movf	(0+(1072+02h))&0ffh,w	;volatile
	addlw	low(_USB_SD_Ptr)
	movwf	(??_USBStdGetDscHandler+0)^00h,c
	movff	(??_USBStdGetDscHandler+0),tblptrl
	if	1	;There is more than 1 active tblptr byte
	global __smallconst
movlw	high(__smallconst)
	movwf	tblptrh
	endif
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	movlw	low highword(__smallconst)
	movwf	tblptru
	endif
	tblrd*+
	
	movff	tablat,(c:_inPipes)	;volatile
	global __smallconst
movlw	high(__smallconst)
	movwf	((c:_inPipes+1))^00h,c	;volatile

	line	2097
	
i2l3425:; BSR set to: 4

	movff	(c:_inPipes),tblptrl	;volatile
	movff	(c:_inPipes+1),tblptrh	;volatile
	clrf	tblptru
	
	movlw	high __ramtop-1
	cpfsgt	tblptrh
	bra	i2u227_47

	tblrd	*
	
	movf	tablat,w
	bra	i2u227_40
i2u227_47:
	movff	tblptrl,fsr1l
	movff	tblptrh,fsr1h
	movf	indf1,w
i2u227_40:
	movwf	(??_USBStdGetDscHandler+0)^00h,c
	movf	((??_USBStdGetDscHandler+0))^00h,c,w
	movwf	(0+((c:_inPipes)+03h))^00h,c	;volatile
	clrf	(1+((c:_inPipes)+03h))^00h,c	;volatile
	line	2098
	goto	i2l478
	line	2108
	
i2l475:; BSR set to: 4

	line	2110
	clrf	(0+((c:_inPipes)+02h))^00h,c	;volatile
	goto	i2l478
	line	2113
	
i2l477:; BSR set to: 4

	line	2114
	clrf	(0+((c:_inPipes)+02h))^00h,c	;volatile
	line	2115
	goto	i2l478
	line	2055
	
i2l3429:; BSR set to: 4

	movf	(0+(1072+03h))&0ffh,w	;volatile
	; Switch size 1, requested type "simple"
; Number of cases is 3, Range of values is 1 to 3
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           10     6 (average)
;	Chosen strategy is simple_byte

	xorlw	1^0	; case 1
	skipnz
	goto	i2l3409
	xorlw	2^1	; case 2
	skipnz
	goto	i2l3413
	xorlw	3^2	; case 3
	skipnz
	goto	i2l3421
	goto	i2l477

	line	2118
	
i2l478:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBStdGetDscHandler
	__end_of_USBStdGetDscHandler:
	signat	_USBStdGetDscHandler,89
	global	_USBStdFeatureReqHandler

;; *************** function _USBStdFeatureReqHandler *****************
;; Defined at:
;;		line 2760 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  p               2   27[COMRAM] PTR struct __BDT
;;		 -> RAM(2047), BDT(48), NULL(0), 
;;  pUEP            2   24[COMRAM] PTR unsigned char 
;;		 -> UEP0(1), 
;;  current_ep_d    1   26[COMRAM] struct .
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         5       0       0       0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 4
;; This function calls:
;;		_USER_USB_CALLBACK_EVENT_HANDLER
;; This function is called by:
;;		_USBCheckStdRequest
;; This function uses a non-reentrant model
;;
psect	text39,class=CODE,space=0,reloc=2,group=0
	line	2760
global __ptext39
__ptext39:
psect	text39
	file	"usb_device.c"
	line	2760
	
_USBStdFeatureReqHandler:
;incstack = 0
	callstack 15
	line	2805
	
i2l3459:
	movlb	4	; () banked
		decf	(0+(1072+02h))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u233_41
	goto	i2u233_40

i2u233_41:
	goto	i2l3469
i2u233_40:
	
i2l3461:; BSR set to: 4

	movf	((1072))&0ffh,w	;volatile
	andlw	(1<<5)-1
	iorlw	0
	btfss	status,2
	goto	i2u234_41
	goto	i2u234_40
i2u234_41:
	goto	i2l3469
i2u234_40:
	line	2808
	
i2l3463:; BSR set to: 4

	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	2809
	
i2l3465:; BSR set to: 4

		movlw	3
	xorwf	(0+(1072+01h))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u235_41
	goto	i2u235_40

i2u235_41:
	goto	i2l560
i2u235_40:
	line	2810
	
i2l3467:; BSR set to: 4

	movlw	low(01h)
	movwf	((c:_RemoteWakeup))^00h,c	;volatile
	goto	i2l3469
	line	2811
	
i2l560:; BSR set to: 4

	line	2812
	clrf	((c:_RemoteWakeup))^00h,c	;volatile
	line	2816
	
i2l3469:; BSR set to: 4

	movf	(0+(1072+02h))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u236_41
	goto	i2u236_40
i2u236_41:
	goto	i2l582
i2u236_40:
	
i2l3471:; BSR set to: 4

	movf	((1072))&0ffh,w	;volatile
	andlw	(1<<5)-1
	xorlw	02h
	btfss	status,2
	goto	i2u237_41
	goto	i2u237_40
i2u237_41:
	goto	i2l582
i2u237_40:
	
i2l3473:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	iorlw	0
	btfsc	status,2
	goto	i2u238_41
	goto	i2u238_40
i2u238_41:
	goto	i2l582
i2u238_40:
	
i2l3475:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	movwf	(??_USBStdFeatureReqHandler+0)^00h,c
		movlw	03h-0
	cpfslt	((??_USBStdFeatureReqHandler+0))^00h,c
	goto	i2u239_41
	goto	i2u239_40

i2u239_41:
	goto	i2l582
i2u239_40:
	
i2l3477:; BSR set to: 4

		movlw	32
	xorwf	((c:_USBDeviceState))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u240_41
	goto	i2u240_40

i2u240_41:
	goto	i2l582
i2u240_40:
	line	2823
	
i2l3479:; BSR set to: 4

	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	2826
	btfsc	(0+(1072+04h))&0ffh,7	;volatile
	goto	i2u241_41
	goto	i2u241_40
i2u241_41:
	goto	i2l3485
i2u241_40:
	line	2828
	
i2l3481:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryOut)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(c:USBStdFeatureReqHandler@p)
	movff	postdec2,(c:USBStdFeatureReqHandler@p+1)
	line	2829
	
i2l3483:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	movwf	(??_USBStdFeatureReqHandler+0)^00h,c
	movf	((??_USBStdFeatureReqHandler+0))^00h,c,w
	addlw	low(_ep_data_out)
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	movwf	((c:USBStdFeatureReqHandler@current_ep_data))^00h,c
	line	2830
	goto	i2l3489
	line	2833
	
i2l3485:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryIn)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(c:USBStdFeatureReqHandler@p)
	movff	postdec2,(c:USBStdFeatureReqHandler@p+1)
	line	2834
	
i2l3487:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	movwf	(??_USBStdFeatureReqHandler+0)^00h,c
	movf	((??_USBStdFeatureReqHandler+0))^00h,c,w
	addlw	low(_ep_data_in)
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	movwf	((c:USBStdFeatureReqHandler@current_ep_data))^00h,c
	line	2841
	
i2l3489:; BSR set to: 4

	btfsc	((c:USBStdFeatureReqHandler@current_ep_data))^00h,c,0
	goto	i2u242_41
	goto	i2u242_40
i2u242_41:
	goto	i2l3493
i2u242_40:
	line	2843
	
i2l3491:; BSR set to: 4

	movlw	low(0FFFBh)
	andwf	((c:USBStdFeatureReqHandler@p))^00h,c,w
	movwf	((c:USBStdFeatureReqHandler@p))^00h,c
	movlw	high(0FFFBh)
	andwf	((c:USBStdFeatureReqHandler@p+1))^00h,c,w
	movwf	1+((c:USBStdFeatureReqHandler@p))^00h,c
	line	2844
	goto	i2l3495
	line	2847
	
i2l3493:; BSR set to: 4

	movlw	04h
	iorwf	((c:USBStdFeatureReqHandler@p))^00h,c,w
	movwf	((c:USBStdFeatureReqHandler@p))^00h,c
	movf	((c:USBStdFeatureReqHandler@p+1))^00h,c,w
	movwf	1+((c:USBStdFeatureReqHandler@p))^00h,c
	line	2853
	
i2l3495:; BSR set to: 4

	btfsc	(0+(1072+04h))&0ffh,7	;volatile
	goto	i2u243_41
	goto	i2u243_40
i2u243_41:
	goto	i2l3499
i2u243_40:
	line	2855
	
i2l3497:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryOut)
	movwf	fsr2l
	clrf	fsr2h
	movff	(c:USBStdFeatureReqHandler@p),postinc2
	movff	(c:USBStdFeatureReqHandler@p+1),postdec2
	line	2856
	goto	i2l3501
	line	2859
	
i2l3499:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryIn)
	movwf	fsr2l
	clrf	fsr2h
	movff	(c:USBStdFeatureReqHandler@p),postinc2
	movff	(c:USBStdFeatureReqHandler@p+1),postdec2
	line	2863
	
i2l3501:; BSR set to: 4

		movlw	3
	xorwf	(0+(1072+01h))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u244_41
	goto	i2u244_40

i2u244_41:
	goto	i2l3511
i2u244_40:
	line	2865
	
i2l3503:; BSR set to: 4

	movff	(c:USBStdFeatureReqHandler@p),fsr2l
	movff	(c:USBStdFeatureReqHandler@p+1),fsr2h
	btfss	c:indf2,7
	goto	i2u245_41
	goto	i2u245_40
i2u245_41:
	goto	i2l570
i2u245_40:
	line	2869
	
i2l3505:; BSR set to: 4

	btfsc	(0+(1072+04h))&0ffh,7	;volatile
	goto	i2u246_41
	goto	i2u246_40
i2u246_41:
	goto	i2l3509
i2u246_40:
	line	2871
	
i2l3507:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	movwf	(??_USBStdFeatureReqHandler+0)^00h,c
	movf	((??_USBStdFeatureReqHandler+0))^00h,c,w
	addlw	low(_ep_data_out)
	movwf	fsr2l
	clrf	fsr2h
	bsf	c:indf2,1
	line	2872
	goto	i2l570
	line	2875
	
i2l3509:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	movwf	(??_USBStdFeatureReqHandler+0)^00h,c
	movf	((??_USBStdFeatureReqHandler+0))^00h,c,w
	addlw	low(_ep_data_in)
	movwf	fsr2l
	clrf	fsr2h
	bsf	c:indf2,1
	line	2877
	
i2l570:; BSR set to: 4

	line	2880
	movff	(c:USBStdFeatureReqHandler@p),fsr2l
	movff	(c:USBStdFeatureReqHandler@p+1),fsr2h
	movlw	0+(2/8)
	bsf	plusw2,(2)&7
	line	2881
	movff	(c:USBStdFeatureReqHandler@p),fsr2l
	movff	(c:USBStdFeatureReqHandler@p+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	2882
	goto	i2l582
	line	2888
	
i2l3511:; BSR set to: 4

	movlw	04h
	xorwf	((c:USBStdFeatureReqHandler@p))^00h,c,w
	movwf	((c:USBStdFeatureReqHandler@p))^00h,c
	movf	((c:USBStdFeatureReqHandler@p+1))^00h,c,w
	movwf	1+((c:USBStdFeatureReqHandler@p))^00h,c
	line	2890
	
i2l3513:; BSR set to: 4

	movff	(c:USBStdFeatureReqHandler@p),fsr2l
	movff	(c:USBStdFeatureReqHandler@p+1),fsr2h
	btfss	c:indf2,7
	goto	i2u247_41
	goto	i2u247_40
i2u247_41:
	goto	i2l3521
i2u247_40:
	line	2894
	
i2l3515:; BSR set to: 4

	movff	(c:USBStdFeatureReqHandler@p),fsr2l
	movff	(c:USBStdFeatureReqHandler@p+1),fsr2h
	movlw	07Fh
	andwf	indf2
	line	2895
	
i2l3517:; BSR set to: 4

	movff	(c:USBStdFeatureReqHandler@p),fsr2l
	movff	(c:USBStdFeatureReqHandler@p+1),fsr2h
	movlw	0+(6/8)
	bsf	plusw2,(6)&7
	line	2896
	
i2l3519:; BSR set to: 4

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event+1))^00h,c
	movlw	low(05h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event))^00h,c
		movff	(c:USBStdFeatureReqHandler@p),(c:USER_USB_CALLBACK_EVENT_HANDLER@pdata)
	movff	(c:USBStdFeatureReqHandler@p+1),(c:USER_USB_CALLBACK_EVENT_HANDLER@pdata+1)

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size+1))^00h,c
	movlw	low(02h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size))^00h,c
	call	_USER_USB_CALLBACK_EVENT_HANDLER	;wreg free
	line	2897
	goto	i2l3523
	line	2901
	
i2l3521:; BSR set to: 4

	movff	(c:USBStdFeatureReqHandler@p),fsr2l
	movff	(c:USBStdFeatureReqHandler@p+1),fsr2h
	movlw	0+(6/8)
	bsf	plusw2,(6)&7
	line	2906
	
i2l3523:
	movlw	04h
	xorwf	((c:USBStdFeatureReqHandler@p))^00h,c,w
	movwf	((c:USBStdFeatureReqHandler@p))^00h,c
	movf	((c:USBStdFeatureReqHandler@p+1))^00h,c,w
	movwf	1+((c:USBStdFeatureReqHandler@p))^00h,c
	line	2912
	
i2l3525:
	btfsc	((c:USBStdFeatureReqHandler@current_ep_data))^00h,c,1
	goto	i2u248_41
	goto	i2u248_40
i2u248_41:
	goto	i2l578
i2u248_40:
	
i2l3527:
	movff	(c:USBStdFeatureReqHandler@p),fsr2l
	movff	(c:USBStdFeatureReqHandler@p+1),fsr2h
	btfss	c:indf2,7
	goto	i2u249_41
	goto	i2u249_40
i2u249_41:
	goto	i2l3537
i2u249_40:
	
i2l578:
	line	2914
	movlb	4	; () banked
	btfsc	(0+(1072+04h))&0ffh,7	;volatile
	goto	i2u250_41
	goto	i2u250_40
i2u250_41:
	goto	i2l3531
i2u250_40:
	line	2916
	
i2l3529:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	movwf	(??_USBStdFeatureReqHandler+0)^00h,c
	movf	((??_USBStdFeatureReqHandler+0))^00h,c,w
	addlw	low(_ep_data_out)
	movwf	fsr2l
	clrf	fsr2h
	bcf	c:indf2,1
	line	2917
	goto	i2l3533
	line	2920
	
i2l3531:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	movwf	(??_USBStdFeatureReqHandler+0)^00h,c
	movf	((??_USBStdFeatureReqHandler+0))^00h,c,w
	addlw	low(_ep_data_in)
	movwf	fsr2l
	clrf	fsr2h
	bcf	c:indf2,1
	line	2923
	
i2l3533:; BSR set to: 4

	movff	(c:USBStdFeatureReqHandler@p),fsr2l
	movff	(c:USBStdFeatureReqHandler@p+1),fsr2h
	movlw	03Bh
	andwf	indf2
	line	2926
	
i2l3535:; BSR set to: 4

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event+1))^00h,c
	movlw	low(05h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@event))^00h,c
		movff	(c:USBStdFeatureReqHandler@p),(c:USER_USB_CALLBACK_EVENT_HANDLER@pdata)
	movff	(c:USBStdFeatureReqHandler@p+1),(c:USER_USB_CALLBACK_EVENT_HANDLER@pdata+1)

	clrf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size+1))^00h,c
	movlw	low(02h)
	movwf	((c:USER_USB_CALLBACK_EVENT_HANDLER@size))^00h,c
	call	_USER_USB_CALLBACK_EVENT_HANDLER	;wreg free
	line	2927
	goto	i2l3539
	line	2931
	
i2l3537:
	movff	(c:USBStdFeatureReqHandler@p),fsr2l
	movff	(c:USBStdFeatureReqHandler@p+1),fsr2h
	movlw	03Bh
	andwf	indf2
	line	2979
	
i2l3539:
	movlb	4	; () banked
	movf	(0+(1072+04h))&0ffh,w	;volatile
	andlw	(1<<4)-1
	movwf	(??_USBStdFeatureReqHandler+0)^00h,c
	clrf	(??_USBStdFeatureReqHandler+0+1)^00h,c

	movlw	low(3952)
	addwf	(??_USBStdFeatureReqHandler+0)^00h,c,w
	movwf	((c:USBStdFeatureReqHandler@pUEP))^00h,c
	movlw	high(3952)
	addwfc	(??_USBStdFeatureReqHandler+0+1)^00h,c,w
	movwf	1+((c:USBStdFeatureReqHandler@pUEP))^00h,c
	line	2983
	
i2l3541:; BSR set to: 4

	movff	(c:USBStdFeatureReqHandler@pUEP),fsr2l
	movff	(c:USBStdFeatureReqHandler@pUEP+1),fsr2h
	movlw	0FEh
	andwf	indf2
	line	2986
	
i2l582:; BSR set to: 4

	return	;funcret
	callstack 0
GLOBAL	__end_of_USBStdFeatureReqHandler
	__end_of_USBStdFeatureReqHandler:
	signat	_USBStdFeatureReqHandler,89
	global	_USER_USB_CALLBACK_EVENT_HANDLER

;; *************** function _USER_USB_CALLBACK_EVENT_HANDLER *****************
;; Defined at:
;;		line 49 in file "usb_device_events.c"
;; Parameters:    Size  Location     Type
;;  event           2   14[COMRAM] enum E46
;;  pdata           2   16[COMRAM] PTR void 
;;		 -> RAM(2047), USTATcopy(1), USBActiveConfiguration(1), BDT(48), 
;;		 -> NULL(0), 
;;  size            2   18[COMRAM] unsigned short 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      _Bool 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         6       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0       0       0       0
;;      Totals:         8       0       0       0       0       0       0       0       0       0
;;Total ram usage:        8 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_CDCInitEP
;;		_USBCheckCDCRequest
;; This function is called by:
;;		_USBDeviceTasks
;;		_USBStdSetCfgHandler
;;		_USBSuspend
;;		_USBWakeFromSuspend
;;		_USBCtrlTrfSetupHandler
;;		_USBCheckStdRequest
;;		_USBStdFeatureReqHandler
;; This function uses a non-reentrant model
;;
psect	text40,class=CODE,space=0,reloc=2,group=0
	file	"usb_device_events.c"
	line	49
global __ptext40
__ptext40:
psect	text40
	file	"usb_device_events.c"
	line	49
	
_USER_USB_CALLBACK_EVENT_HANDLER:; BSR set to: 4

;incstack = 0
	callstack 18
	line	51
	
i2l3243:
	goto	i2l3251
	line	76
	
i2l3245:
	call	_CDCInitEP	;wreg free
	line	77
	goto	i2l729
	line	85
	
i2l3247:
	call	_USBCheckCDCRequest	;wreg free
	line	86
	goto	i2l729
	line	51
	
i2l3251:
	movff	(c:USER_USB_CALLBACK_EVENT_HANDLER@event),??_USER_USB_CALLBACK_EVENT_HANDLER+0
	movff	(c:USER_USB_CALLBACK_EVENT_HANDLER@event+1),??_USER_USB_CALLBACK_EVENT_HANDLER+0+1
	; Switch on 2 bytes has been partitioned into a top level switch of size 1, and 2 sub-switches
; Switch size 1, requested type "simple"
; Number of cases is 2, Range of values is 0 to 127
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            7     4 (average)
;	Chosen strategy is simple_byte

	movf ??_USER_USB_CALLBACK_EVENT_HANDLER+0+1^00h,c,w
	xorlw	0^0	; case 0
	skipnz
	goto	i2l5667
	xorlw	127^0	; case 127
	skipnz
	goto	i2l5669
	goto	i2l729
	
i2l5667:
; Switch size 1, requested type "simple"
; Number of cases is 8, Range of values is 1 to 117
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           25    13 (average)
;	Chosen strategy is simple_byte

	movf ??_USER_USB_CALLBACK_EVENT_HANDLER+0^00h,c,w
	xorlw	1^0	; case 1
	skipnz
	goto	i2l3245
	xorlw	2^1	; case 2
	skipnz
	goto	i2l729
	xorlw	3^2	; case 3
	skipnz
	goto	i2l3247
	xorlw	5^3	; case 5
	skipnz
	goto	i2l729
	xorlw	114^5	; case 114
	skipnz
	goto	i2l729
	xorlw	115^114	; case 115
	skipnz
	goto	i2l729
	xorlw	116^115	; case 116
	skipnz
	goto	i2l729
	xorlw	117^116	; case 117
	skipnz
	goto	i2l729
	goto	i2l729
	
i2l5669:
; Switch size 1, requested type "simple"
; Number of cases is 1, Range of values is 255 to 255
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            4     3 (average)
;	Chosen strategy is simple_byte

	movf ??_USER_USB_CALLBACK_EVENT_HANDLER+0^00h,c,w
	xorlw	255^0	; case 255
	skipnz
	goto	i2l729
	goto	i2l729

	line	98
	
i2l729:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USER_USB_CALLBACK_EVENT_HANDLER
	__end_of_USER_USB_CALLBACK_EVENT_HANDLER:
	signat	_USER_USB_CALLBACK_EVENT_HANDLER,12409
	global	_USBCheckCDCRequest

;; *************** function _USBCheckCDCRequest *****************
;; Defined at:
;;		line 147 in file "usb_device_cdc.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_USER_USB_CALLBACK_EVENT_HANDLER
;; This function uses a non-reentrant model
;;
psect	text41,class=CODE,space=0,reloc=2,group=0
	file	"usb_device_cdc.c"
	line	147
global __ptext41
__ptext41:
psect	text41
	file	"usb_device_cdc.c"
	line	147
	
_USBCheckCDCRequest:
;incstack = 0
	callstack 17
	line	152
	
i2l3185:
	movlb	4	; () banked
	movf	((1072))&0ffh,w	;volatile
	andlw	(1<<5)-1
	decf	wreg
	btfsc	status,2
	goto	i2u201_41
	goto	i2u201_40
i2u201_41:
	goto	i2l3189
i2u201_40:
	goto	i2l638
	line	157
	
i2l3189:; BSR set to: 4

	swapf	((1072))&0ffh,w	;volatile
	rrcf	wreg,f
	andlw	(1<<2)-1
	decf	wreg
	btfsc	status,2
	goto	i2u202_41
	goto	i2u202_40
i2u202_41:
	goto	i2l3193
i2u202_40:
	goto	i2l638
	line	163
	
i2l3193:; BSR set to: 4

	movf	(0+(1072+04h))&0ffh,w	;volatile
	btfsc	status,2
	goto	i2u203_41
	goto	i2u203_40
i2u203_41:
	goto	i2l3223
i2u203_40:
	
i2l3195:; BSR set to: 4

		decf	(0+(1072+04h))&0ffh,w	;volatile
	btfsc	status,2
	goto	i2u204_41
	goto	i2u204_40

i2u204_41:
	goto	i2l3223
i2u204_40:
	goto	i2l638
	line	171
	
i2l3199:; BSR set to: 4

		movlw	low(_dummy_encapsulated_cmd_response)
	movwf	((c:_inPipes))^00h,c	;volatile
	movlw	high(_dummy_encapsulated_cmd_response)
	movwf	((c:_inPipes+1))^00h,c	;volatile

	line	172
	
i2l3201:; BSR set to: 4

	clrf	(1+((c:_inPipes)+03h))^00h,c	;volatile
	movlw	low(08h)
	movwf	(0+((c:_inPipes)+03h))^00h,c	;volatile
	line	173
	
i2l3203:; BSR set to: 4

	bsf	(0+((c:_inPipes)+02h))^00h,c,0	;volatile
	line	174
	
i2l3205:; BSR set to: 4

	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	175
	goto	i2l638
	line	178
	
i2l3207:; BSR set to: 4

		movlw	low(_dummy_encapsulated_cmd_response)
	movwf	((c:_inPipes))^00h,c	;volatile
	movlw	high(_dummy_encapsulated_cmd_response)
	movwf	((c:_inPipes+1))^00h,c	;volatile

	line	179
	
i2l3209:; BSR set to: 4

	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	180
	goto	i2l638
	line	184
	
i2l645:; BSR set to: 4

	line	185
	movff	0+(1072+06h),0+((c:_outPipes)+03h)	;volatile
	movff	1+(1072+06h),1+((c:_outPipes)+03h)	;volatile
	line	186
	
i2l3211:; BSR set to: 4

		movlw	low(_line_coding)
	movwf	((c:_outPipes))^00h,c	;volatile
	movlw	high(_line_coding)
	movwf	((c:_outPipes+1))^00h,c	;volatile

	line	187
		movlw	low(0)
	movwf	(0+((c:_outPipes)+05h))^00h,c	;volatile
	movlw	high(0)
	movwf	(1+((c:_outPipes)+05h))^00h,c	;volatile

	line	188
	
i2l3213:; BSR set to: 4

	bsf	(0+((c:_outPipes)+02h))^00h,c,7	;volatile
	line	189
	goto	i2l638
	line	192
	
i2l3215:; BSR set to: 4

		movlw	low(_line_coding)
	movwf	((c:_inPipes))^00h,c	;volatile
	movlw	high(_line_coding)
	movwf	((c:_inPipes+1))^00h,c	;volatile

	
i2l3217:; BSR set to: 4

	clrf	(1+((c:_inPipes)+03h))^00h,c	;volatile
	movlw	low(07h)
	movwf	(0+((c:_inPipes)+03h))^00h,c	;volatile
	
i2l3219:; BSR set to: 4

	movlw	low(0C1h)
	movwf	(0+((c:_inPipes)+02h))^00h,c	;volatile
	line	196
	goto	i2l638
	line	198
	
i2l647:; BSR set to: 4

	line	199
	movff	0+(1072+02h),(_control_signal_bitmap)	;volatile
	line	231
	bsf	(0+((c:_inPipes)+02h))^00h,c,7	;volatile
	line	232
	goto	i2l638
	line	166
	
i2l3223:; BSR set to: 4

	movf	(0+(1072+01h))&0ffh,w	;volatile
	; Switch size 1, requested type "simple"
; Number of cases is 5, Range of values is 0 to 34
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           16     9 (average)
;	Chosen strategy is simple_byte

	xorlw	0^0	; case 0
	skipnz
	goto	i2l3199
	xorlw	1^0	; case 1
	skipnz
	goto	i2l3207
	xorlw	32^1	; case 32
	skipnz
	goto	i2l645
	xorlw	33^32	; case 33
	skipnz
	goto	i2l3215
	xorlw	34^33	; case 34
	skipnz
	goto	i2l647
	goto	i2l638

	line	260
	
i2l638:; BSR set to: 4

	return	;funcret
	callstack 0
GLOBAL	__end_of_USBCheckCDCRequest
	__end_of_USBCheckCDCRequest:
	signat	_USBCheckCDCRequest,89
	global	_CDCInitEP

;; *************** function _CDCInitEP *****************
;; Defined at:
;;		line 294 in file "usb_device_cdc.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		_USBEnableEndpoint
;;		i2_USBTransferOnePacket
;; This function is called by:
;;		_USER_USB_CALLBACK_EVENT_HANDLER
;; This function uses a non-reentrant model
;;
psect	text42,class=CODE,space=0,reloc=2,group=0
	line	294
global __ptext42
__ptext42:
psect	text42
	file	"usb_device_cdc.c"
	line	294
	
_CDCInitEP:; BSR set to: 4

;incstack = 0
	callstack 15
	line	297
	
i2l3225:
	movlw	low(04B00h)
	movlb	1	; () banked
	movwf	((_line_coding))&0ffh
	movlw	high(04B00h)
	movwf	((_line_coding+1))&0ffh
	movlw	low highword(04B00h)
	movwf	((_line_coding+2))&0ffh
	movlw	high highword(04B00h)
	movwf	((_line_coding+3))&0ffh
	line	298
	
i2l3227:; BSR set to: 1

	clrf	(0+(_line_coding+04h))&0ffh
	line	299
	
i2l3229:; BSR set to: 1

	clrf	(0+(_line_coding+05h))&0ffh
	line	300
	movlw	low(08h)
	movwf	(0+(_line_coding+06h))&0ffh
	line	302
	
i2l3231:; BSR set to: 1

	clrf	((c:_cdc_rx_len))^00h,c
	line	315
	
i2l3233:; BSR set to: 1

	movlw	low(01Ah)
	movwf	((c:USBEnableEndpoint@options))^00h,c
	movlw	(01h)&0ffh
	
	call	_USBEnableEndpoint
	line	316
	
i2l3235:
	movlw	low(01Eh)
	movwf	((c:USBEnableEndpoint@options))^00h,c
	movlw	(02h)&0ffh
	
	call	_USBEnableEndpoint
	line	318
	
i2l3237:
	movlw	low(0)
	movwf	((c:i2USBTransferOnePacket@dir))^00h,c
		movlw	low(1344)
	movwf	((c:i2USBTransferOnePacket@data))^00h,c
	movlw	high(1344)
	movwf	((c:i2USBTransferOnePacket@data+1))^00h,c

	movlw	low(040h)
	movwf	((c:i2USBTransferOnePacket@len))^00h,c
	movlw	(02h)&0ffh
	
	call	i2_USBTransferOnePacket
	movff	0+?i2_USBTransferOnePacket,(c:_CDCDataOutHandle)
	movff	1+?i2_USBTransferOnePacket,(c:_CDCDataOutHandle+1)
	line	319
	
i2l3239:
		movlw	low(0)
	movlb	0	; () banked
	movwf	((_CDCDataInHandle))&0ffh
	movlw	high(0)
	movwf	((_CDCDataInHandle+1))&0ffh

	line	346
	
i2l3241:; BSR set to: 0

	clrf	((c:_cdc_trf_state))^00h,c
	line	347
	
i2l651:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_CDCInitEP
	__end_of_CDCInitEP:
	signat	_CDCInitEP,89
	global	i2_USBTransferOnePacket

;; *************** function i2_USBTransferOnePacket *****************
;; Defined at:
;;		line 1001 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;  ep              1    wreg     unsigned char 
;;  dir             1    0[COMRAM] unsigned char 
;;  data            2    1[COMRAM] PTR unsigned char 
;;		 -> cdc_data_tx(64), cdc_data_rx(64), NULL(0), 
;;  len             1    3[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  ep              1    8[COMRAM] unsigned char 
;;  handle          2    9[COMRAM] PTR volatile struct __BD
;;		 -> RAM(2047), BDT(48), NULL(0), 
;; Return value:  Size  Location     Type
;;                  2    0[COMRAM] PTR void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         4       0       0       0       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0       0       0       0
;;      Temps:          4       0       0       0       0       0       0       0       0       0
;;      Totals:        11       0       0       0       0       0       0       0       0       0
;;Total ram usage:       11 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_CDCInitEP
;; This function uses a non-reentrant model
;;
psect	text43,class=CODE,space=0,reloc=2,group=0
	file	"usb_device.c"
	line	1001
global __ptext43
__ptext43:
psect	text43
	file	"usb_device.c"
	line	1001
	
i2_USBTransferOnePacket:; BSR set to: 0

;incstack = 0
	callstack 16
	line	1006
	movwf	((c:i2USBTransferOnePacket@ep))^00h,c
	
i2l3155:
	movf	((c:i2USBTransferOnePacket@dir))^00h,c,w
	btfsc	status,2
	goto	i2u198_41
	goto	i2u198_40
i2u198_41:
	goto	i2l3159
i2u198_40:
	line	1009
	
i2l3157:
	movf	((c:i2USBTransferOnePacket@ep))^00h,c,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryIn)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(c:i2USBTransferOnePacket@handle)
	movff	postdec2,(c:i2USBTransferOnePacket@handle+1)
	line	1010
	goto	i2l3161
	line	1014
	
i2l3159:
	movf	((c:i2USBTransferOnePacket@ep))^00h,c,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryOut)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(c:i2USBTransferOnePacket@handle)
	movff	postdec2,(c:i2USBTransferOnePacket@handle+1)
	line	1019
	
i2l3161:
	movf	((c:i2USBTransferOnePacket@handle))^00h,c,w
iorwf	((c:i2USBTransferOnePacket@handle+1))^00h,c,w
	btfss	status,2
	goto	i2u199_41
	goto	i2u199_40

i2u199_41:
	goto	i2l3167
i2u199_40:
	line	1021
	
i2l3163:
		movlw	low(0)
	movwf	((c:?i2_USBTransferOnePacket))^00h,c
	movlw	high(0)
	movwf	((c:?i2_USBTransferOnePacket+1))^00h,c

	goto	i2l375
	line	1035
	
i2l3167:
	lfsr	2,02h
	movf	((c:i2USBTransferOnePacket@handle))^00h,c,w
	addwf	fsr2l
	movf	((c:i2USBTransferOnePacket@handle+1))^00h,c,w
	addwfc	fsr2h
	movff	(c:i2USBTransferOnePacket@data),postinc2
	movff	(c:i2USBTransferOnePacket@data+1),postdec2
	line	1036
	lfsr	2,01h
	movf	((c:i2USBTransferOnePacket@handle))^00h,c,w
	addwf	fsr2l
	movf	((c:i2USBTransferOnePacket@handle+1))^00h,c,w
	addwfc	fsr2h
	movff	(c:i2USBTransferOnePacket@len),indf2

	line	1037
	
i2l3169:
	movff	(c:i2USBTransferOnePacket@handle),fsr2l
	movff	(c:i2USBTransferOnePacket@handle+1),fsr2h
	movlw	040h
	andwf	indf2
	line	1038
	
i2l3171:
	movff	(c:i2USBTransferOnePacket@handle),fsr2l
	movff	(c:i2USBTransferOnePacket@handle+1),fsr2h
	movlw	0+(3/8)
	bsf	plusw2,(3)&7
	line	1039
	
i2l3173:
	movff	(c:i2USBTransferOnePacket@handle),fsr2l
	movff	(c:i2USBTransferOnePacket@handle+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	1042
	
i2l3175:
	movf	((c:i2USBTransferOnePacket@dir))^00h,c,w
	btfsc	status,2
	goto	i2u200_41
	goto	i2u200_40
i2u200_41:
	goto	i2l3179
i2u200_40:
	line	1045
	
i2l3177:
	movf	((c:i2USBTransferOnePacket@ep))^00h,c,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryIn)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,??i2_USBTransferOnePacket+0
	movff	postdec2,??i2_USBTransferOnePacket+0+1
	movlw	04h
	xorwf	(??i2_USBTransferOnePacket+0)^00h,c,w
	movwf	(??i2_USBTransferOnePacket+2)^00h,c
	movf	(??i2_USBTransferOnePacket+0+1)^00h,c,w
	movwf	1+(??i2_USBTransferOnePacket+2)^00h,c
	movf	((c:i2USBTransferOnePacket@ep))^00h,c,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryIn)
	movwf	fsr2l
	clrf	fsr2h
	movff	??i2_USBTransferOnePacket+2,postinc2
	movff	??i2_USBTransferOnePacket+2+1,postdec2

	line	1046
	goto	i2l3181
	line	1050
	
i2l3179:
	movf	((c:i2USBTransferOnePacket@ep))^00h,c,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryOut)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,??i2_USBTransferOnePacket+0
	movff	postdec2,??i2_USBTransferOnePacket+0+1
	movlw	04h
	xorwf	(??i2_USBTransferOnePacket+0)^00h,c,w
	movwf	(??i2_USBTransferOnePacket+2)^00h,c
	movf	(??i2_USBTransferOnePacket+0+1)^00h,c,w
	movwf	1+(??i2_USBTransferOnePacket+2)^00h,c
	movf	((c:i2USBTransferOnePacket@ep))^00h,c,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryOut)
	movwf	fsr2l
	clrf	fsr2h
	movff	??i2_USBTransferOnePacket+2,postinc2
	movff	??i2_USBTransferOnePacket+2+1,postdec2

	line	1052
	
i2l3181:
		movff	(c:i2USBTransferOnePacket@handle),(c:?i2_USBTransferOnePacket)
	movff	(c:i2USBTransferOnePacket@handle+1),(c:?i2_USBTransferOnePacket+1)

	line	1053
	
i2l375:
	return	;funcret
	callstack 0
GLOBAL	__end_ofi2_USBTransferOnePacket
	__end_ofi2_USBTransferOnePacket:
	signat	i2_USBTransferOnePacket,16474
	global	_USBEnableEndpoint

;; *************** function _USBEnableEndpoint *****************
;; Defined at:
;;		line 884 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;  ep              1    wreg     unsigned char 
;;  options         1   10[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  ep              1   13[COMRAM] unsigned char 
;;  p               2   11[COMRAM] PTR unsigned char 
;;		 -> UEP0(1), 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         1       0       0       0       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         4       0       0       0       0       0       0       0       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_USBConfigureEndpoint
;; This function is called by:
;;		_CDCInitEP
;; This function uses a non-reentrant model
;;
psect	text44,class=CODE,space=0,reloc=2,group=0
	line	884
global __ptext44
__ptext44:
psect	text44
	file	"usb_device.c"
	line	884
	
_USBEnableEndpoint:
;incstack = 0
	callstack 15
	line	890
	movwf	((c:USBEnableEndpoint@ep))^00h,c
	
i2l3143:
	
	btfss	((c:USBEnableEndpoint@options))^00h,c,(2)&7
	goto	i2u196_41
	goto	i2u196_40
i2u196_41:
	goto	i2l3147
i2u196_40:
	line	892
	
i2l3145:
	movlw	low(0)
	movwf	((c:USBConfigureEndpoint@direction))^00h,c
	movf	((c:USBEnableEndpoint@ep))^00h,c,w
	
	call	_USBConfigureEndpoint
	line	894
	
i2l3147:
	
	btfss	((c:USBEnableEndpoint@options))^00h,c,(1)&7
	goto	i2u197_41
	goto	i2u197_40
i2u197_41:
	goto	i2l3151
i2u197_40:
	line	896
	
i2l3149:
	movlw	low(01h)
	movwf	((c:USBConfigureEndpoint@direction))^00h,c
	movf	((c:USBEnableEndpoint@ep))^00h,c,w
	
	call	_USBConfigureEndpoint
	line	905
	
i2l3151:
	movlw	low(3952)
	addwf	((c:USBEnableEndpoint@ep))^00h,c,w
	movwf	((c:USBEnableEndpoint@p))^00h,c
	clrf	1+((c:USBEnableEndpoint@p))^00h,c
	movlw	high(3952)
	addwfc	1+((c:USBEnableEndpoint@p))^00h,c
	line	907
	
i2l3153:
	movff	(c:USBEnableEndpoint@p),fsr2l
	movff	(c:USBEnableEndpoint@p+1),fsr2h
	movff	(c:USBEnableEndpoint@options),indf2

	line	908
	
i2l369:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBEnableEndpoint
	__end_of_USBEnableEndpoint:
	signat	_USBEnableEndpoint,8313
	global	_USBConfigureEndpoint

;; *************** function _USBConfigureEndpoint *****************
;; Defined at:
;;		line 1549 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;  EPNum           1    wreg     unsigned char 
;;  direction       1    0[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  EPNum           1    7[COMRAM] unsigned char 
;;  handle          2    8[COMRAM] PTR volatile struct __BD
;;		 -> BDT(48), 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         1       0       0       0       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0       0       0       0
;;      Temps:          6       0       0       0       0       0       0       0       0       0
;;      Totals:        10       0       0       0       0       0       0       0       0       0
;;Total ram usage:       10 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_USBEnableEndpoint
;; This function uses a non-reentrant model
;;
psect	text45,class=CODE,space=0,reloc=2,group=0
	line	1549
global __ptext45
__ptext45:
psect	text45
	file	"usb_device.c"
	line	1549
	
_USBConfigureEndpoint:
;incstack = 0
	callstack 15
	line	1555
	movwf	((c:USBConfigureEndpoint@EPNum))^00h,c
	
i2l3127:
		movlw	low(1024)
	movwf	((c:USBConfigureEndpoint@handle))^00h,c
	movlw	high(1024)
	movwf	((c:USBConfigureEndpoint@handle+1))^00h,c

	line	1556
	
i2l3129:
	movf	((c:USBConfigureEndpoint@direction))^00h,c,w
	movwf	(??_USBConfigureEndpoint+0)^00h,c
	clrf	(??_USBConfigureEndpoint+0+1)^00h,c

	bcf	status,0
	rlcf	(??_USBConfigureEndpoint+0)^00h,c,f
	rlcf	(??_USBConfigureEndpoint+0+1)^00h,c,f
	movf	((c:USBConfigureEndpoint@EPNum))^00h,c,w
	movwf	(??_USBConfigureEndpoint+2)^00h,c
	clrf	(??_USBConfigureEndpoint+2+1)^00h,c

	bcf	status,0
	rlcf	(??_USBConfigureEndpoint+2)^00h,c
	rlcf	(??_USBConfigureEndpoint+2+1)^00h,c
	bcf	status,0
	rlcf	(??_USBConfigureEndpoint+2)^00h,c
	rlcf	(??_USBConfigureEndpoint+2+1)^00h,c
	movf	(??_USBConfigureEndpoint+0)^00h,c,w
	addwf	(??_USBConfigureEndpoint+2)^00h,c,w
	movwf	(??_USBConfigureEndpoint+4)^00h,c
	movf	(??_USBConfigureEndpoint+0+1)^00h,c,w
	addwfc	(??_USBConfigureEndpoint+2+1)^00h,c,w
	movwf	1+(??_USBConfigureEndpoint+4)^00h,c
	bcf	status,0
	rlcf	(??_USBConfigureEndpoint+4)^00h,c
	rlcf	(??_USBConfigureEndpoint+4+1)^00h,c
	bcf	status,0
	rlcf	(??_USBConfigureEndpoint+4)^00h,c
	rlcf	(??_USBConfigureEndpoint+4+1)^00h,c
	movf	(??_USBConfigureEndpoint+4)^00h,c,w
	addwf	((c:USBConfigureEndpoint@handle))^00h,c
	movf	(??_USBConfigureEndpoint+4+1)^00h,c,w
	addwfc	((c:USBConfigureEndpoint@handle+1))^00h,c
	line	1558
	
i2l3131:
	movff	(c:USBConfigureEndpoint@handle),fsr2l
	movff	(c:USBConfigureEndpoint@handle+1),fsr2h
	bcf	c:indf2,7
	line	1563
	
i2l3133:
	movf	((c:USBConfigureEndpoint@direction))^00h,c,w
	btfss	status,2
	goto	i2u195_41
	goto	i2u195_40
i2u195_41:
	goto	i2l3137
i2u195_40:
	line	1565
	
i2l3135:
	movf	((c:USBConfigureEndpoint@EPNum))^00h,c,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryOut)
	movwf	fsr2l
	clrf	fsr2h
	movff	(c:USBConfigureEndpoint@handle),postinc2
	movff	(c:USBConfigureEndpoint@handle+1),postdec2
	line	1566
	goto	i2l3139
	line	1569
	
i2l3137:
	movf	((c:USBConfigureEndpoint@EPNum))^00h,c,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_pBDTEntryIn)
	movwf	fsr2l
	clrf	fsr2h
	movff	(c:USBConfigureEndpoint@handle),postinc2
	movff	(c:USBConfigureEndpoint@handle+1),postdec2
	line	1573
	
i2l3139:
	movff	(c:USBConfigureEndpoint@handle),fsr2l
	movff	(c:USBConfigureEndpoint@handle+1),fsr2h
	bcf	c:indf2,6
	line	1574
	
i2l3141:
	lfsr	2,04h
	movf	((c:USBConfigureEndpoint@handle))^00h,c,w
	addwf	fsr2l
	movf	((c:USBConfigureEndpoint@handle+1))^00h,c,w
	addwfc	fsr2h
	bsf	c:indf2,6
	line	1591
	
i2l416:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBConfigureEndpoint
	__end_of_USBConfigureEndpoint:
	signat	_USBConfigureEndpoint,8313
	global	_USBCtrlTrfOutHandler

;; *************** function _USBCtrlTrfOutHandler *****************
;; Defined at:
;;		line 2544 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		_USBCtrlTrfRxService
;; This function is called by:
;;		_USBCtrlEPService
;; This function uses a non-reentrant model
;;
psect	text46,class=CODE,space=0,reloc=2,group=0
	line	2544
global __ptext46
__ptext46:
psect	text46
	file	"usb_device.c"
	line	2544
	
_USBCtrlTrfOutHandler:
;incstack = 0
	callstack 19
	line	2546
	
i2l3773:
		movlw	2
	xorwf	((c:_controlTransferState))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u270_41
	goto	i2u270_40

i2u270_41:
	goto	i2l520
i2u270_40:
	line	2548
	
i2l3775:
	call	_USBCtrlTrfRxService	;wreg free
	line	2549
	goto	i2l524
	line	2550
	
i2l520:
	line	2554
	clrf	((c:_controlTransferState))^00h,c	;volatile
	line	2561
	
i2l3777:
	movf	((c:_BothEP0OutUOWNsSet))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u271_41
	goto	i2u271_40
i2u271_41:
	goto	i2l522
i2u271_40:
	line	2563
	
i2l3779:
	lfsr	2,01h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(020h)
	movwf	indf2
	line	2564
	lfsr	2,02h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(1072)
	movwf	postinc2,c
	movlw	high(1072)
	movwf	postdec2,c
	line	2565
	
i2l3781:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	low(0Ch)
	movwf	indf2
	line	2566
	
i2l3783:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	2567
	goto	i2l524
	line	2568
	
i2l522:
	line	2570
	clrf	((c:_BothEP0OutUOWNsSet))^00h,c	;volatile
	line	2573
	
i2l524:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBCtrlTrfOutHandler
	__end_of_USBCtrlTrfOutHandler:
	signat	_USBCtrlTrfOutHandler,89
	global	_USBCtrlTrfRxService

;; *************** function _USBCtrlTrfRxService *****************
;; Defined at:
;;		line 1858 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  byteToRead      1    1[COMRAM] unsigned char 
;;  i               1    0[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_USBCtrlEPAllowStatusStage
;; This function is called by:
;;		_USBCtrlTrfOutHandler
;; This function uses a non-reentrant model
;;
psect	text47,class=CODE,space=0,reloc=2,group=0
	line	1858
global __ptext47
__ptext47:
psect	text47
	file	"usb_device.c"
	line	1858
	
_USBCtrlTrfRxService:
;incstack = 0
	callstack 19
	line	1865
	
i2l3615:
	lfsr	2,01h
	movf	((c:_pBDTEntryEP0OutCurrent))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutCurrent+1))^00h,c,w
	addwfc	fsr2h
	movf	indf2,w
	movwf	((c:USBCtrlTrfRxService@byteToRead))^00h,c
	line	1871
	
i2l3617:
	movf	((c:USBCtrlTrfRxService@byteToRead))^00h,c,w
	subwf	(0+((c:_outPipes)+03h))^00h,c,w	;volatile
	movlw	0
	subwfb	(1+((c:_outPipes)+03h))^00h,c,w	;volatile
	btfsc	status,0
	goto	i2u261_41
	goto	i2u261_40
i2u261_41:
	goto	i2l3621
i2u261_40:
	line	1873
	
i2l3619:
	movff	0+((c:_outPipes)+03h),(c:USBCtrlTrfRxService@byteToRead)	;volatile
	line	1876
	
i2l3621:
	movf	((c:USBCtrlTrfRxService@byteToRead))^00h,c,w
	subwf	(0+((c:_outPipes)+03h))^00h,c	;volatile
	movlw	0
	subwfb	(1+((c:_outPipes)+03h))^00h,c	;volatile
	line	1880
	
i2l3623:
	clrf	((c:USBCtrlTrfRxService@i))^00h,c
	goto	i2l3631
	line	1882
	
i2l3625:
	movlw	low(1104)
	addwf	((c:USBCtrlTrfRxService@i))^00h,c,w
	movwf	c:fsr2l
	clrf	1+c:fsr2l
	movlw	high(1104)
	addwfc	1+c:fsr2l
	movff	(c:_outPipes),fsr1l	;volatile
	movff	(c:_outPipes+1),fsr1h	;volatile
	movff	indf2,indf1
	
i2l3627:
	infsnz	((c:_outPipes))^00h,c	;volatile
	incf	((c:_outPipes+1))^00h,c	;volatile
	line	1880
	
i2l3629:
	incf	((c:USBCtrlTrfRxService@i))^00h,c
	
i2l3631:
		movf	((c:USBCtrlTrfRxService@byteToRead))^00h,c,w
	subwf	((c:USBCtrlTrfRxService@i))^00h,c,w
	btfss	status,0
	goto	i2u262_41
	goto	i2u262_40

i2u262_41:
	goto	i2l3625
i2u262_40:
	line	1887
	
i2l3633:
	movf	(0+((c:_outPipes)+03h))^00h,c,w	;volatile
iorwf	(1+((c:_outPipes)+03h))^00h,c,w	;volatile
	btfsc	status,2
	goto	i2u263_41
	goto	i2u263_40

i2u263_41:
	goto	i2l3647
i2u263_40:
	line	1889
	
i2l3635:
	lfsr	2,01h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(020h)
	movwf	indf2
	line	1890
	lfsr	2,02h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(1104)
	movwf	postinc2,c
	movlw	high(1104)
	movwf	postdec2,c
	line	1891
	
i2l3637:
	movff	(c:_pBDTEntryEP0OutCurrent),fsr2l
	movff	(c:_pBDTEntryEP0OutCurrent+1),fsr2h
	btfsc	c:indf2,6
	goto	i2u264_41
	goto	i2u264_40
i2u264_41:
	goto	i2l3643
i2u264_40:
	line	1893
	
i2l3639:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	low(048h)
	movwf	indf2
	line	1894
	
i2l3641:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	1895
	goto	i2l457
	line	1898
	
i2l3643:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	low(08h)
	movwf	indf2
	line	1899
	
i2l3645:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	goto	i2l457
	line	1907
	
i2l3647:
	lfsr	2,01h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(020h)
	movwf	indf2
	line	1908
	lfsr	2,02h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(1072)
	movwf	postinc2,c
	movlw	high(1072)
	movwf	postdec2,c
	line	1912
	
i2l3649:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	low(04h)
	movwf	indf2
	line	1913
	
i2l3651:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	1920
	
i2l3653:
	line	1932
	
i2l455:
	line	1933
	bcf	(0+((c:_outPipes)+02h))^00h,c,7	;volatile
	line	1947
	
i2l3655:
	movf	((c:_USBDeferStatusStagePacket))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u265_41
	goto	i2u265_40
i2u265_41:
	goto	i2l457
i2u265_40:
	line	1949
	
i2l3657:
	call	_USBCtrlEPAllowStatusStage	;wreg free
	line	1953
	
i2l457:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBCtrlTrfRxService
	__end_of_USBCtrlTrfRxService:
	signat	_USBCtrlTrfRxService,89
	global	_USBCtrlEPAllowStatusStage

;; *************** function _USBCtrlEPAllowStatusStage *****************
;; Defined at:
;;		line 1422 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_USBDeviceTasks
;;		_USBCtrlEPServiceComplete
;;		_USBCtrlTrfRxService
;; This function uses a non-reentrant model
;;
psect	text48,class=CODE,space=0,reloc=2,group=0
	line	1422
global __ptext48
__ptext48:
psect	text48
	file	"usb_device.c"
	line	1422
	
_USBCtrlEPAllowStatusStage:
;incstack = 0
	callstack 19
	line	1429
	
i2l3313:
	movf	((c:_USBStatusStageEnabledFlag1))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u214_41
	goto	i2u214_40
i2u214_41:
	goto	i2l405
i2u214_40:
	line	1431
	
i2l3315:
	movlw	low(01h)
	movwf	((c:_USBStatusStageEnabledFlag1))^00h,c	;volatile
	line	1432
	movf	((c:_USBStatusStageEnabledFlag2))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u215_41
	goto	i2u215_40
i2u215_41:
	goto	i2l405
i2u215_40:
	line	1434
	
i2l3317:
	movlw	low(01h)
	movwf	((c:_USBStatusStageEnabledFlag2))^00h,c	;volatile
	line	1438
	
i2l3319:
		movlw	2
	xorwf	((c:_controlTransferState))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u216_41
	goto	i2u216_40

i2u216_41:
	goto	i2l3327
i2u216_40:
	line	1440
	
i2l3321:
	lfsr	2,01h
	movf	((c:_pBDTEntryIn))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryIn+1))^00h,c,w
	addwfc	fsr2h
	clrf	indf2
	line	1441
	
i2l3323:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	low(048h)
	movwf	indf2
	line	1442
	
i2l3325:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	1443
	goto	i2l405
	line	1444
	
i2l3327:
		decf	((c:_controlTransferState))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u217_41
	goto	i2u217_40

i2u217_41:
	goto	i2l405
i2u217_40:
	line	1446
	
i2l3329:
	clrf	((c:_BothEP0OutUOWNsSet))^00h,c	;volatile
	line	1451
	
i2l3331:
	lfsr	2,01h
	movf	((c:_pBDTEntryEP0OutCurrent))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutCurrent+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(020h)
	movwf	indf2
	line	1452
	lfsr	2,02h
	movf	((c:_pBDTEntryEP0OutCurrent))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutCurrent+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(1072)
	movwf	postinc2,c
	movlw	high(1072)
	movwf	postdec2,c
	line	1453
	
i2l3333:
	movff	(c:_pBDTEntryEP0OutCurrent),fsr2l
	movff	(c:_pBDTEntryEP0OutCurrent+1),fsr2h
	movlw	low(04h)
	movwf	indf2
	line	1454
	
i2l3335:
	movff	(c:_pBDTEntryEP0OutCurrent),fsr2l
	movff	(c:_pBDTEntryEP0OutCurrent+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	1455
	
i2l3337:
	movlw	low(01h)
	movwf	((c:_BothEP0OutUOWNsSet))^00h,c	;volatile
	line	1459
	
i2l3339:
	lfsr	2,01h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(020h)
	movwf	indf2
	line	1460
	
i2l3341:
	lfsr	2,02h
	movf	((c:_pBDTEntryEP0OutNext))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryEP0OutNext+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(1072)
	movwf	postinc2,c
	movlw	high(1072)
	movwf	postdec2,c
	line	1461
	
i2l3343:
	movff	(c:_pBDTEntryEP0OutNext),fsr2l
	movff	(c:_pBDTEntryEP0OutNext+1),fsr2h
	movlw	low(080h)
	movwf	indf2
	line	1465
	
i2l405:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBCtrlEPAllowStatusStage
	__end_of_USBCtrlEPAllowStatusStage:
	signat	_USBCtrlEPAllowStatusStage,89
	global	_USBCtrlTrfInHandler

;; *************** function _USBCtrlTrfInHandler *****************
;; Defined at:
;;		line 2598 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  lastDTS         1    1[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_USBCtrlTrfTxService
;; This function is called by:
;;		_USBCtrlEPService
;; This function uses a non-reentrant model
;;
psect	text49,class=CODE,space=0,reloc=2,group=0
	line	2598
global __ptext49
__ptext49:
psect	text49
	file	"usb_device.c"
	line	2598
	
_USBCtrlTrfInHandler:
;incstack = 0
	callstack 20
	line	2602
	
i2l3785:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	0
	btfsc	c:indf2,6
	movlw	1
	movwf	((c:USBCtrlTrfInHandler@lastDTS))^00h,c
	line	2605
	
i2l3787:
	movlw	04h
	xorwf	((c:_pBDTEntryIn))^00h,c,w
	movwf	((c:_pBDTEntryIn))^00h,c
	movf	((c:_pBDTEntryIn+1))^00h,c,w
	movwf	1+((c:_pBDTEntryIn))^00h,c
	line	2610
	
i2l3789:
		movlw	8
	xorwf	((c:_USBDeviceState))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u272_41
	goto	i2u272_40

i2u272_41:
	goto	i2l3799
i2u272_40:
	line	2612
	
i2l3791:
	movlb	4	; () banked
	movf	(0+(1072+02h))&0ffh,w	;volatile
	andlw	low(07Fh)
	movwf	((c:3950))^0f00h,c	;volatile
	line	2613
	
i2l3793:; BSR set to: 4

	movf	((c:3950))^0f00h,c,w	;volatile
	btfsc	status,2
	goto	i2u273_41
	goto	i2u273_40
i2u273_41:
	goto	i2l3797
i2u273_40:
	line	2615
	
i2l3795:; BSR set to: 4

	movlw	low(010h)
	movwf	((c:_USBDeviceState))^00h,c	;volatile
	line	2616
	goto	i2l3799
	line	2619
	
i2l3797:; BSR set to: 4

	movlw	low(04h)
	movwf	((c:_USBDeviceState))^00h,c	;volatile
	line	2624
	
i2l3799:
		decf	((c:_controlTransferState))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u274_41
	goto	i2u274_40

i2u274_41:
	goto	i2l530
i2u274_40:
	line	2626
	
i2l3801:
	lfsr	2,02h
	movf	((c:_pBDTEntryIn))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryIn+1))^00h,c,w
	addwfc	fsr2h
	movlw	low(1104)
	movwf	postinc2,c
	movlw	high(1104)
	movwf	postdec2,c
	line	2627
	
i2l3803:
	call	_USBCtrlTrfTxService	;wreg free
	line	2633
	
i2l3805:
		movlw	2
	xorwf	((c:_shortPacketStatus))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u275_41
	goto	i2u275_40

i2u275_41:
	goto	i2l3811
i2u275_40:
	line	2637
	
i2l3807:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	low(04h)
	movwf	indf2
	line	2638
	
i2l3809:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	2639
	goto	i2l538
	line	2642
	
i2l3811:
	movf	((c:USBCtrlTrfInHandler@lastDTS))^00h,c,w
	btfss	status,2
	goto	i2u276_41
	goto	i2u276_40
i2u276_41:
	goto	i2l3817
i2u276_40:
	line	2644
	
i2l3813:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	low(048h)
	movwf	indf2
	line	2645
	
i2l3815:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	line	2646
	goto	i2l538
	line	2649
	
i2l3817:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	low(08h)
	movwf	indf2
	line	2650
	
i2l3819:
	movff	(c:_pBDTEntryIn),fsr2l
	movff	(c:_pBDTEntryIn+1),fsr2h
	movlw	0+(7/8)
	bsf	plusw2,(7)&7
	goto	i2l538
	line	2654
	
i2l530:
	line	2659
	btfss	(0+((c:_outPipes)+02h))^00h,c,7	;volatile
	goto	i2u277_41
	goto	i2u277_40
i2u277_41:
	goto	i2l536
i2u277_40:
	line	2661
	
i2l3821:
	line	2664
	
i2l537:
	line	2665
	bcf	(0+((c:_outPipes)+02h))^00h,c,7	;volatile
	line	2666
	
i2l536:
	line	2668
	clrf	((c:_controlTransferState))^00h,c	;volatile
	line	2673
	
i2l538:
	return	;funcret
	callstack 0
GLOBAL	__end_of_USBCtrlTrfInHandler
	__end_of_USBCtrlTrfInHandler:
	signat	_USBCtrlTrfInHandler,89
	global	_USBCtrlTrfTxService

;; *************** function _USBCtrlTrfTxService *****************
;; Defined at:
;;		line 1777 in file "usb_device.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  byteToSend      1    0[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3 BANK4hh BANK4hl  BANK5h   BANK6   BANK7
;;      Params:         0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_USBCtrlEPAllowDataStage
;;		_USBCtrlTrfInHandler
;; This function uses a non-reentrant model
;;
psect	text50,class=CODE,space=0,reloc=2,group=0
	line	1777
global __ptext50
__ptext50:
psect	text50
	file	"usb_device.c"
	line	1777
	
_USBCtrlTrfTxService:
;incstack = 0
	callstack 18
	line	1783
	
i2l3261:
	movlw	low(020h)
	movwf	((c:USBCtrlTrfTxService@byteToSend))^00h,c
	line	1784
	
i2l3263:
		movf	(1+((c:_inPipes)+03h))^00h,c,w	;volatile
	bnz	i2u205_41
	movlw	32
	subwf	 (0+((c:_inPipes)+03h))^00h,c,w	;volatile
	btfsc	status,0
	goto	i2u205_41
	goto	i2u205_40

i2u205_41:
	goto	i2l3275
i2u205_40:
	line	1786
	
i2l3265:
	movff	0+((c:_inPipes)+03h),(c:USBCtrlTrfTxService@byteToSend)	;volatile
	line	1793
	
i2l3267:
	movf	((c:_shortPacketStatus))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u206_41
	goto	i2u206_40
i2u206_41:
	goto	i2l3271
i2u206_40:
	line	1795
	
i2l3269:
	movlw	low(01h)
	movwf	((c:_shortPacketStatus))^00h,c	;volatile
	line	1796
	goto	i2l3275
	line	1797
	
i2l3271:
		decf	((c:_shortPacketStatus))^00h,c,w	;volatile
	btfss	status,2
	goto	i2u207_41
	goto	i2u207_40

i2u207_41:
	goto	i2l3275
i2u207_40:
	line	1799
	
i2l3273:
	movlw	low(02h)
	movwf	((c:_shortPacketStatus))^00h,c	;volatile
	line	1805
	
i2l3275:
	movf	((c:USBCtrlTrfTxService@byteToSend))^00h,c,w
	subwf	(0+((c:_inPipes)+03h))^00h,c	;volatile
	movlw	0
	subwfb	(1+((c:_inPipes)+03h))^00h,c	;volatile
	line	1810
	
i2l3277:
	lfsr	2,01h
	movf	((c:_pBDTEntryIn))^00h,c,w
	addwf	fsr2l
	movf	((c:_pBDTEntryIn+1))^00h,c,w
	addwfc	fsr2h
	movff	(c:USBCtrlTrfTxService@byteToSend),indf2

	line	1814
	
i2l3279:
		movlw	low(1104)
	movlb	1	; () banked
	movwf	((_pDst))&0ffh
	movlw	high(1104)
	movwf	((_pDst+1))&0ffh

	line	1815
	
i2l3281:; BSR set to: 1

	btfsc	(0+((c:_inPipes)+02h))^00h,c,0	;volatile
	goto	i2u208_41
	goto	i2u208_40
i2u208_41:
	goto	i2l3303
i2u208_40:
	goto	i2l3293
	line	1819
	
i2l3285:; BSR set to: 1

	movff	(c:_inPipes),tblptrl	;volatile
	movff	(c:_inPipes+1),tblptrh	;volatile
	clrf	tblptru
	
	movff	(_pDst),fsr2l
	movff	(_pDst+1),fsr2h
	movlw	high __ramtop-1
	cpfsgt	tblptrh
	bra	i2u209_47

	tblrd	*
	
	movf	tablat,w
	bra	i2u209_40
i2u209_47:
	movff	tblptrl,fsr1l
	movff	tblptrh,fsr1h
	movf	indf1,w
i2u209_40:
	movwf	indf2
	
i2l3287:
	infsnz	((c:_inPipes))^00h,c	;volatile
	incf	((c:_inPipes+1))^00h,c	;volatile
	
i2l3289:
	movlb	1	; () banked
	infsnz	((_pDst))&0ffh
	incf	((_pDst+1))&0ffh
	line	1820
	
i2l3291:; BSR set to: 1

	decf	((c:USBCtrlTrfTxService@byteToSend))^00h,c
	line	1817
	
i2l3293:; BSR set to: 1

	movf	((c:USBCtrlTrfTxService@byteToSend))^00h,c,w
	btfss	status,2
	goto	i2u210_41
	goto	i2u210_40
i2u210_41:
	goto	i2l3285
i2u210_40:
	goto	i2l444
	line	1827
	
i2l3295:; BSR set to: 1

	movff	(c:_inPipes),tblptrl	;volatile
	movff	(c:_inPipes+1),tblptrh	;volatile
	clrf	tblptru
	
	movff	(_pDst),fsr2l
	movff	(_pDst+1),fsr2h
	movlw	high __ramtop-1
	cpfsgt	tblptrh
	bra	i2u211_47

	tblrd	*
	
	movf	tablat,w
	bra	i2u211_40
i2u211_47:
	movff	tblptrl,fsr1l
	movff	tblptrh,fsr1h
	movf	indf1,w
i2u211_40:
	movwf	indf2
	
i2l3297:
	infsnz	((c:_inPipes))^00h,c	;volatile
	incf	((c:_inPipes+1))^00h,c	;volatile
	
i2l3299:
	movlb	1	; () banked
	infsnz	((_pDst))&0ffh
	incf	((_pDst+1))&0ffh
	line	1828
	
i2l3301:; BSR set to: 1

	decf	((c:USBCtrlTrfTxService@byteToSend))^00h,c
	line	1825
	
i2l3303:; BSR set to: 1

	movf	((c:USBCtrlTrfTxService@byteToSend))^00h,c,w
	btfss	status,2
	goto	i2u212_41
	goto	i2u212_40
i2u212_41:
	goto	i2l3295
i2u212_40:
	line	1831
	
i2l444:; BSR set to: 1

	return	;funcret
	callstack 0
GLOBAL	__end_of_USBCtrlTrfTxService
	__end_of_USBCtrlTrfTxService:
	signat	_USBCtrlTrfTxService,89
psect	smallconst
	db 0	; dummy byte at the end
	global	__smallconst
__smallconst	set	__psmallconst
	global	__mediumconst
__mediumconst	set	__psmallconst
	GLOBAL	__activetblptr
__activetblptr	EQU	2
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
	global	btemp
	btemp set 01h

	DABS	1,1,1	;btemp
	global	int$flags
	int$flags	set btemp
	global btemp0
	btemp0 set btemp+0
	global btemp1
	btemp1 set btemp+1
	end
