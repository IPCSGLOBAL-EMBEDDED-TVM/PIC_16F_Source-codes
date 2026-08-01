opt subtitle "HI-TECH Software Omniscient Code Generator (Lite mode) build 7503"

opt pagewidth 120

	opt lm

	processor	16F877A
clrc	macro
	bcf	3,0
	endm
clrz	macro
	bcf	3,2
	endm
setc	macro
	bsf	3,0
	endm
setz	macro
	bsf	3,2
	endm
skipc	macro
	btfss	3,0
	endm
skipz	macro
	btfss	3,2
	endm
skipnc	macro
	btfsc	3,0
	endm
skipnz	macro
	btfsc	3,2
	endm
indf	equ	0
indf0	equ	0
pc	equ	2
pcl	equ	2
status	equ	3
fsr	equ	4
fsr0	equ	4
c	equ	1
z	equ	0
pclath	equ	10
	FNCALL	_main,_delay
	FNROOT	_main
	global	main@F1088
	global	main@F1086
psect	idataBANK0,class=CODE,space=0,delta=2
global __pidataBANK0
__pidataBANK0:
	file	"C:\Users\USER\Desktop\Ancy\PIC\STEPPER&7SEG\STEPPER7SEG.C"
	line	12

;initializer for main@F1088
	retlw	01h
	retlw	0

	retlw	03h
	retlw	0

	retlw	02h
	retlw	0

	retlw	06h
	retlw	0

	retlw	04h
	retlw	0

	retlw	0Ch
	retlw	0

	retlw	08h
	retlw	0

	retlw	09h
	retlw	0

psect	idataBANK1,class=CODE,space=0,delta=2
global __pidataBANK1
__pidataBANK1:
	line	11

;initializer for main@F1086
	retlw	03Fh
	retlw	0

	retlw	06h
	retlw	0

	retlw	05Bh
	retlw	0

	retlw	04Fh
	retlw	0

	retlw	066h
	retlw	0

	retlw	06Dh
	retlw	0

	retlw	07Dh
	retlw	0

	retlw	07h
	retlw	0

	retlw	07Fh
	retlw	0

	retlw	06Fh
	retlw	0

	global	_PORTB
_PORTB	set	6
	global	_PORTC
_PORTC	set	7
	global	_TRISB
_TRISB	set	134
	global	_TRISC
_TRISC	set	135
	file	"STEPPER&7SEG.as"
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

psect	dataBANK0,class=BANK0,space=1
global __pdataBANK0
__pdataBANK0:
	file	"C:\Users\USER\Desktop\Ancy\PIC\STEPPER&7SEG\STEPPER7SEG.C"
	line	12
main@F1088:
       ds      16

psect	dataBANK1,class=BANK1,space=1
global __pdataBANK1
__pdataBANK1:
	file	"C:\Users\USER\Desktop\Ancy\PIC\STEPPER&7SEG\STEPPER7SEG.C"
	line	11
main@F1086:
       ds      20

global btemp
psect inittext,class=CODE,delta=2
global init_fetch,btemp
;	Called with low address in FSR and high address in W
init_fetch:
	movf btemp,w
	movwf pclath
	movf btemp+1,w
	movwf pc
global init_ram
;Called with:
;	high address of idata address in btemp 
;	low address of idata address in btemp+1 
;	low address of data in FSR
;	high address + 1 of data in btemp-1
init_ram:
	fcall init_fetch
	movwf indf,f
	incf fsr,f
	movf fsr,w
	xorwf btemp-1,w
	btfsc status,2
	retlw 0
	incf btemp+1,f
	btfsc status,2
	incf btemp,f
	goto init_ram
; Initialize objects allocated to BANK1
psect cinit,class=CODE,delta=2
global init_ram, __pidataBANK1
	bcf	status, 7	;select IRP bank0
	movlw low(__pdataBANK1+20)
	movwf btemp-1,f
	movlw high(__pidataBANK1)
	movwf btemp,f
	movlw low(__pidataBANK1)
	movwf btemp+1,f
	movlw low(__pdataBANK1)
	movwf fsr,f
	fcall init_ram
; Initialize objects allocated to BANK0
psect cinit,class=CODE,delta=2
global init_ram, __pidataBANK0
	movlw low(__pdataBANK0+16)
	movwf btemp-1,f
	movlw high(__pidataBANK0)
	movwf btemp,f
	movlw low(__pidataBANK0)
	movwf btemp+1,f
	movlw low(__pdataBANK0)
	movwf fsr,f
	fcall init_ram
psect cinit,class=CODE,delta=2
global end_of_initialization

;End of C runtime variable initialization code

end_of_initialization:
clrf status
ljmp _main	;jump to C main() function
psect	cstackCOMMON,class=COMMON,space=1
global __pcstackCOMMON
__pcstackCOMMON:
	global	?_delay
?_delay:	; 0 bytes @ 0x0
	global	?_main
?_main:	; 0 bytes @ 0x0
	global	delay@a
delay@a:	; 2 bytes @ 0x0
	ds	2
	global	??_delay
??_delay:	; 0 bytes @ 0x2
	ds	1
	global	delay@i
delay@i:	; 2 bytes @ 0x3
	ds	2
	global	??_main
??_main:	; 0 bytes @ 0x5
	ds	4
psect	cstackBANK0,class=BANK0,space=1
global __pcstackBANK0
__pcstackBANK0:
	global	main@B
main@B:	; 16 bytes @ 0x0
	ds	16
	global	main@A
main@A:	; 20 bytes @ 0x10
	ds	20
	global	main@i
main@i:	; 2 bytes @ 0x24
	ds	2
	global	main@i_1237
main@i_1237:	; 2 bytes @ 0x26
	ds	2
	global	main@i_1238
main@i_1238:	; 2 bytes @ 0x28
	ds	2
	global	main@i_1239
main@i_1239:	; 2 bytes @ 0x2A
	ds	2
	global	main@i_1240
main@i_1240:	; 2 bytes @ 0x2C
	ds	2
	global	main@i_1241
main@i_1241:	; 2 bytes @ 0x2E
	ds	2
	global	main@i_1242
main@i_1242:	; 2 bytes @ 0x30
	ds	2
	global	main@i_1243
main@i_1243:	; 2 bytes @ 0x32
	ds	2
	global	main@i_1244
main@i_1244:	; 2 bytes @ 0x34
	ds	2
;;Data sizes: Strings 0, constant 0, data 36, bss 0, persistent 0 stack 0
;;Auto spaces:   Size  Autos    Used
;; COMMON          14      9       9
;; BANK0           80     54      70
;; BANK1           80      0      20
;; BANK3           96      0       0
;; BANK2           96      0       0

;;
;; Pointer list with targets:



;;
;; Critical Paths under _main in COMMON
;;
;;   _main->_delay
;;
;; Critical Paths under _main in BANK0
;;
;;   None.
;;
;; Critical Paths under _main in BANK1
;;
;;   None.
;;
;; Critical Paths under _main in BANK3
;;
;;   None.
;;
;; Critical Paths under _main in BANK2
;;
;;   None.

;;
;;Main: autosize = 0, tempsize = 4, incstack = 0, save=0
;;

;;
;;Call Graph Tables:
;;
;; ---------------------------------------------------------------------------------
;; (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;; ---------------------------------------------------------------------------------
;; (0) _main                                                58    58      0     822
;;                                              5 COMMON     4     4      0
;;                                              0 BANK0     54    54      0
;;                              _delay
;; ---------------------------------------------------------------------------------
;; (1) _delay                                                5     3      2      46
;;                                              0 COMMON     5     3      2
;; ---------------------------------------------------------------------------------
;; Estimated maximum stack depth 1
;; ---------------------------------------------------------------------------------

;; Call Graph Graphs:

;; _main (ROOT)
;;   _delay
;;

;; Address spaces:

;;Name               Size   Autos  Total    Cost      Usage
;;BANK3               60      0       0       9        0.0%
;;BITBANK3            60      0       0       8        0.0%
;;SFR3                 0      0       0       4        0.0%
;;BITSFR3              0      0       0       4        0.0%
;;BANK2               60      0       0      11        0.0%
;;BITBANK2            60      0       0      10        0.0%
;;SFR2                 0      0       0       5        0.0%
;;BITSFR2              0      0       0       5        0.0%
;;SFR1                 0      0       0       2        0.0%
;;BITSFR1              0      0       0       2        0.0%
;;BANK1               50      0      14       7       25.0%
;;BITBANK1            50      0       0       6        0.0%
;;CODE                 0      0       0       0        0.0%
;;DATA                 0      0      64      12        0.0%
;;ABS                  0      0      63       3        0.0%
;;NULL                 0      0       0       0        0.0%
;;STACK                0      0       1       2        0.0%
;;BANK0               50     36      46       5       87.5%
;;BITBANK0            50      0       0       4        0.0%
;;SFR0                 0      0       0       1        0.0%
;;BITSFR0              0      0       0       1        0.0%
;;COMMON               E      9       9       1       64.3%
;;BITCOMMON            E      0       0       0        0.0%
;;EEDATA             100      0       0       0        0.0%

	global	_main
psect	maintext,global,class=CODE,delta=2
global __pmaintext
__pmaintext:

;; *************** function _main *****************
;; Defined at:
;;		line 6 in file "C:\Users\USER\Desktop\Ancy\PIC\STEPPER&7SEG\STEPPER7SEG.C"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               2   52[BANK0 ] int 
;;  i               2   50[BANK0 ] int 
;;  i               2   48[BANK0 ] int 
;;  i               2   46[BANK0 ] int 
;;  i               2   44[BANK0 ] int 
;;  i               2   42[BANK0 ] int 
;;  i               2   40[BANK0 ] int 
;;  i               2   38[BANK0 ] int 
;;  i               2   36[BANK0 ] int 
;;  A              20   16[BANK0 ] int [10]
;;  B              16    0[BANK0 ] int [8]
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 17F/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0      54       0       0       0
;;      Temps:          4       0       0       0       0
;;      Totals:         4      54       0       0       0
;;Total ram usage:       58 bytes
;; Hardware stack levels required when called:    1
;; This function calls:
;;		_delay
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext
	file	"C:\Users\USER\Desktop\Ancy\PIC\STEPPER&7SEG\STEPPER7SEG.C"
	line	6
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
	opt	stack 7
; Regs used in _main: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	7
;STEPPER7SEG.C: 7: while(1)
	
l687:	
	line	9
	
l2019:	
;STEPPER7SEG.C: 8: {
;STEPPER7SEG.C: 9: TRISC=0X00;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	clrf	(135)^080h	;volatile
	line	10
;STEPPER7SEG.C: 10: TRISB=0X00;
	clrf	(134)^080h	;volatile
	line	11
	
l2021:	
;STEPPER7SEG.C: 11: int A[]={0X3F,0X06,0X5B,0X4F,0X66,0X6D,0X7D,0X07,0X7F,0X6F};
	movlw	(main@A)&0ffh
	movwf	fsr0
	movlw	low(main@F1086)
	movwf	(??_main+0)+0
	movf	fsr0,w
	movwf	((??_main+0)+0+1)
	movlw	20
	movwf	((??_main+0)+0+2)
u2360:
	movf	(??_main+0)+0,w
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	
	movf	indf,w
	movwf	((??_main+0)+0+3)
	incf	(??_main+0)+0,f
	movf	((??_main+0)+0+1),w
	movwf	fsr0
	
	movf	((??_main+0)+0+3),w
	movwf	indf
	incf	((??_main+0)+0+1),f
	decfsz	((??_main+0)+0+2),f
	goto	u2360
	line	12
	
l2023:	
;STEPPER7SEG.C: 12: int B[]={0X01,0X03,0X02,0X06,0X04,0X0C,0X08,0X09};
	movlw	(main@B)&0ffh
	movwf	fsr0
	movlw	low(main@F1088)
	movwf	(??_main+0)+0
	movf	fsr0,w
	movwf	((??_main+0)+0+1)
	movlw	16
	movwf	((??_main+0)+0+2)
u2370:
	movf	(??_main+0)+0,w
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	
	movf	indf,w
	movwf	((??_main+0)+0+3)
	incf	(??_main+0)+0,f
	movf	((??_main+0)+0+1),w
	movwf	fsr0
	
	movf	((??_main+0)+0+3),w
	movwf	indf
	incf	((??_main+0)+0+1),f
	decfsz	((??_main+0)+0+2),f
	goto	u2370
	line	13
;STEPPER7SEG.C: 13: for(int i=0;i<8;i++)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(main@i)
	clrf	(main@i+1)
	
l2025:	
	movf	(main@i+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(08h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2385
	movlw	low(08h)
	subwf	(main@i),w
u2385:

	skipc
	goto	u2381
	goto	u2380
u2381:
	goto	l2029
u2380:
	goto	l687
	
l2027:	
	goto	l687
	line	14
	
l692:	
	line	15
	
l2029:	
;STEPPER7SEG.C: 14: {
;STEPPER7SEG.C: 15: for(int i=0;i<6;i++)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(main@i_1237)
	clrf	(main@i_1237+1)
	
l2031:	
	movf	(main@i_1237+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2395
	movlw	low(06h)
	subwf	(main@i_1237),w
u2395:

	skipc
	goto	u2391
	goto	u2390
u2391:
	goto	l2035
u2390:
	goto	l2047
	
l2033:	
	goto	l2047
	line	16
	
l694:	
	line	17
	
l2035:	
;STEPPER7SEG.C: 16: {
;STEPPER7SEG.C: 17: PORTC=A[i];
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@i_1237),w
	movwf	(??_main+0)+0
	addwf	(??_main+0)+0,w
	addlw	main@A&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(7)	;volatile
	line	18
	
l2037:	
;STEPPER7SEG.C: 18: delay(5000);
	movlw	low(01388h)
	movwf	(?_delay)
	movlw	high(01388h)
	movwf	((?_delay))+1
	fcall	_delay
	line	19
	
l2039:	
;STEPPER7SEG.C: 19: PORTB=0X01;
	movlw	(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(6)	;volatile
	line	20
	
l2041:	
;STEPPER7SEG.C: 20: delay(1000);
	movlw	low(03E8h)
	movwf	(?_delay)
	movlw	high(03E8h)
	movwf	((?_delay))+1
	fcall	_delay
	line	15
	
l2043:	
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	addwf	(main@i_1237),f
	skipnc
	incf	(main@i_1237+1),f
	movlw	high(01h)
	addwf	(main@i_1237+1),f
	
l2045:	
	movf	(main@i_1237+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2405
	movlw	low(06h)
	subwf	(main@i_1237),w
u2405:

	skipc
	goto	u2401
	goto	u2400
u2401:
	goto	l2035
u2400:
	goto	l2047
	
l695:	
	line	22
	
l2047:	
;STEPPER7SEG.C: 21: }
;STEPPER7SEG.C: 22: for(int i=0;i<6;i++)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(main@i_1238)
	clrf	(main@i_1238+1)
	
l2049:	
	movf	(main@i_1238+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2415
	movlw	low(06h)
	subwf	(main@i_1238),w
u2415:

	skipc
	goto	u2411
	goto	u2410
u2411:
	goto	l2053
u2410:
	goto	l2065
	
l2051:	
	goto	l2065
	line	23
	
l696:	
	line	24
	
l2053:	
;STEPPER7SEG.C: 23: {
;STEPPER7SEG.C: 24: PORTC=A[i];
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@i_1238),w
	movwf	(??_main+0)+0
	addwf	(??_main+0)+0,w
	addlw	main@A&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(7)	;volatile
	line	25
	
l2055:	
;STEPPER7SEG.C: 25: delay(5000);
	movlw	low(01388h)
	movwf	(?_delay)
	movlw	high(01388h)
	movwf	((?_delay))+1
	fcall	_delay
	line	26
	
l2057:	
;STEPPER7SEG.C: 26: PORTB=0X03;
	movlw	(03h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(6)	;volatile
	line	27
	
l2059:	
;STEPPER7SEG.C: 27: delay(1000);
	movlw	low(03E8h)
	movwf	(?_delay)
	movlw	high(03E8h)
	movwf	((?_delay))+1
	fcall	_delay
	line	22
	
l2061:	
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	addwf	(main@i_1238),f
	skipnc
	incf	(main@i_1238+1),f
	movlw	high(01h)
	addwf	(main@i_1238+1),f
	
l2063:	
	movf	(main@i_1238+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2425
	movlw	low(06h)
	subwf	(main@i_1238),w
u2425:

	skipc
	goto	u2421
	goto	u2420
u2421:
	goto	l2053
u2420:
	goto	l2065
	
l697:	
	line	29
	
l2065:	
;STEPPER7SEG.C: 28: }
;STEPPER7SEG.C: 29: for(int i=0;i<6;i++)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(main@i_1239)
	clrf	(main@i_1239+1)
	
l2067:	
	movf	(main@i_1239+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2435
	movlw	low(06h)
	subwf	(main@i_1239),w
u2435:

	skipc
	goto	u2431
	goto	u2430
u2431:
	goto	l2071
u2430:
	goto	l2083
	
l2069:	
	goto	l2083
	line	30
	
l698:	
	line	31
	
l2071:	
;STEPPER7SEG.C: 30: {
;STEPPER7SEG.C: 31: PORTC=A[i];
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@i_1239),w
	movwf	(??_main+0)+0
	addwf	(??_main+0)+0,w
	addlw	main@A&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(7)	;volatile
	line	32
	
l2073:	
;STEPPER7SEG.C: 32: delay(5000);
	movlw	low(01388h)
	movwf	(?_delay)
	movlw	high(01388h)
	movwf	((?_delay))+1
	fcall	_delay
	line	33
	
l2075:	
;STEPPER7SEG.C: 33: PORTB=0X02;
	movlw	(02h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(6)	;volatile
	line	34
	
l2077:	
;STEPPER7SEG.C: 34: delay(1000);
	movlw	low(03E8h)
	movwf	(?_delay)
	movlw	high(03E8h)
	movwf	((?_delay))+1
	fcall	_delay
	line	29
	
l2079:	
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	addwf	(main@i_1239),f
	skipnc
	incf	(main@i_1239+1),f
	movlw	high(01h)
	addwf	(main@i_1239+1),f
	
l2081:	
	movf	(main@i_1239+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2445
	movlw	low(06h)
	subwf	(main@i_1239),w
u2445:

	skipc
	goto	u2441
	goto	u2440
u2441:
	goto	l2071
u2440:
	goto	l2083
	
l699:	
	line	36
	
l2083:	
;STEPPER7SEG.C: 35: }
;STEPPER7SEG.C: 36: for(int i=0;i<6;i++)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(main@i_1240)
	clrf	(main@i_1240+1)
	
l2085:	
	movf	(main@i_1240+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2455
	movlw	low(06h)
	subwf	(main@i_1240),w
u2455:

	skipc
	goto	u2451
	goto	u2450
u2451:
	goto	l2089
u2450:
	goto	l2101
	
l2087:	
	goto	l2101
	line	37
	
l700:	
	line	38
	
l2089:	
;STEPPER7SEG.C: 37: {
;STEPPER7SEG.C: 38: PORTC=A[i];
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@i_1240),w
	movwf	(??_main+0)+0
	addwf	(??_main+0)+0,w
	addlw	main@A&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(7)	;volatile
	line	39
	
l2091:	
;STEPPER7SEG.C: 39: delay(5000);
	movlw	low(01388h)
	movwf	(?_delay)
	movlw	high(01388h)
	movwf	((?_delay))+1
	fcall	_delay
	line	40
	
l2093:	
;STEPPER7SEG.C: 40: PORTB=0X06;
	movlw	(06h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(6)	;volatile
	line	41
	
l2095:	
;STEPPER7SEG.C: 41: delay(1000);
	movlw	low(03E8h)
	movwf	(?_delay)
	movlw	high(03E8h)
	movwf	((?_delay))+1
	fcall	_delay
	line	36
	
l2097:	
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	addwf	(main@i_1240),f
	skipnc
	incf	(main@i_1240+1),f
	movlw	high(01h)
	addwf	(main@i_1240+1),f
	
l2099:	
	movf	(main@i_1240+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2465
	movlw	low(06h)
	subwf	(main@i_1240),w
u2465:

	skipc
	goto	u2461
	goto	u2460
u2461:
	goto	l2089
u2460:
	goto	l2101
	
l701:	
	line	43
	
l2101:	
;STEPPER7SEG.C: 42: }
;STEPPER7SEG.C: 43: for(int i=0;i<6;i++)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(main@i_1241)
	clrf	(main@i_1241+1)
	
l2103:	
	movf	(main@i_1241+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2475
	movlw	low(06h)
	subwf	(main@i_1241),w
u2475:

	skipc
	goto	u2471
	goto	u2470
u2471:
	goto	l2107
u2470:
	goto	l2119
	
l2105:	
	goto	l2119
	line	44
	
l702:	
	line	45
	
l2107:	
;STEPPER7SEG.C: 44: {
;STEPPER7SEG.C: 45: PORTC=A[i];
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@i_1241),w
	movwf	(??_main+0)+0
	addwf	(??_main+0)+0,w
	addlw	main@A&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(7)	;volatile
	line	46
	
l2109:	
;STEPPER7SEG.C: 46: delay(5000);
	movlw	low(01388h)
	movwf	(?_delay)
	movlw	high(01388h)
	movwf	((?_delay))+1
	fcall	_delay
	line	47
	
l2111:	
;STEPPER7SEG.C: 47: PORTB=0X04;
	movlw	(04h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(6)	;volatile
	line	48
	
l2113:	
;STEPPER7SEG.C: 48: delay(1000);
	movlw	low(03E8h)
	movwf	(?_delay)
	movlw	high(03E8h)
	movwf	((?_delay))+1
	fcall	_delay
	line	43
	
l2115:	
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	addwf	(main@i_1241),f
	skipnc
	incf	(main@i_1241+1),f
	movlw	high(01h)
	addwf	(main@i_1241+1),f
	
l2117:	
	movf	(main@i_1241+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2485
	movlw	low(06h)
	subwf	(main@i_1241),w
u2485:

	skipc
	goto	u2481
	goto	u2480
u2481:
	goto	l2107
u2480:
	goto	l2119
	
l703:	
	line	50
	
l2119:	
;STEPPER7SEG.C: 49: }
;STEPPER7SEG.C: 50: for(int i=0;i<6;i++)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(main@i_1242)
	clrf	(main@i_1242+1)
	
l2121:	
	movf	(main@i_1242+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2495
	movlw	low(06h)
	subwf	(main@i_1242),w
u2495:

	skipc
	goto	u2491
	goto	u2490
u2491:
	goto	l2125
u2490:
	goto	l2137
	
l2123:	
	goto	l2137
	line	51
	
l704:	
	line	52
	
l2125:	
;STEPPER7SEG.C: 51: {
;STEPPER7SEG.C: 52: PORTC=A[i];
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@i_1242),w
	movwf	(??_main+0)+0
	addwf	(??_main+0)+0,w
	addlw	main@A&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(7)	;volatile
	line	53
	
l2127:	
;STEPPER7SEG.C: 53: delay(5000);
	movlw	low(01388h)
	movwf	(?_delay)
	movlw	high(01388h)
	movwf	((?_delay))+1
	fcall	_delay
	line	54
	
l2129:	
;STEPPER7SEG.C: 54: PORTB=0X0C;
	movlw	(0Ch)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(6)	;volatile
	line	55
	
l2131:	
;STEPPER7SEG.C: 55: delay(1000);
	movlw	low(03E8h)
	movwf	(?_delay)
	movlw	high(03E8h)
	movwf	((?_delay))+1
	fcall	_delay
	line	50
	
l2133:	
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	addwf	(main@i_1242),f
	skipnc
	incf	(main@i_1242+1),f
	movlw	high(01h)
	addwf	(main@i_1242+1),f
	
l2135:	
	movf	(main@i_1242+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2505
	movlw	low(06h)
	subwf	(main@i_1242),w
u2505:

	skipc
	goto	u2501
	goto	u2500
u2501:
	goto	l2125
u2500:
	goto	l2137
	
l705:	
	line	57
	
l2137:	
;STEPPER7SEG.C: 56: }
;STEPPER7SEG.C: 57: for(int i=0;i<6;i++)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(main@i_1243)
	clrf	(main@i_1243+1)
	
l2139:	
	movf	(main@i_1243+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2515
	movlw	low(06h)
	subwf	(main@i_1243),w
u2515:

	skipc
	goto	u2511
	goto	u2510
u2511:
	goto	l2143
u2510:
	goto	l2155
	
l2141:	
	goto	l2155
	line	58
	
l706:	
	line	59
	
l2143:	
;STEPPER7SEG.C: 58: {
;STEPPER7SEG.C: 59: PORTC=A[i];
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@i_1243),w
	movwf	(??_main+0)+0
	addwf	(??_main+0)+0,w
	addlw	main@A&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(7)	;volatile
	line	60
	
l2145:	
;STEPPER7SEG.C: 60: delay(5000);
	movlw	low(01388h)
	movwf	(?_delay)
	movlw	high(01388h)
	movwf	((?_delay))+1
	fcall	_delay
	line	61
	
l2147:	
;STEPPER7SEG.C: 61: PORTB=0X08;
	movlw	(08h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(6)	;volatile
	line	62
	
l2149:	
;STEPPER7SEG.C: 62: delay(1000);
	movlw	low(03E8h)
	movwf	(?_delay)
	movlw	high(03E8h)
	movwf	((?_delay))+1
	fcall	_delay
	line	57
	
l2151:	
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	addwf	(main@i_1243),f
	skipnc
	incf	(main@i_1243+1),f
	movlw	high(01h)
	addwf	(main@i_1243+1),f
	
l2153:	
	movf	(main@i_1243+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2525
	movlw	low(06h)
	subwf	(main@i_1243),w
u2525:

	skipc
	goto	u2521
	goto	u2520
u2521:
	goto	l2143
u2520:
	goto	l2155
	
l707:	
	line	64
	
l2155:	
;STEPPER7SEG.C: 63: }
;STEPPER7SEG.C: 64: for(int i=0;i<6;i++)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(main@i_1244)
	clrf	(main@i_1244+1)
	
l2157:	
	movf	(main@i_1244+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2535
	movlw	low(06h)
	subwf	(main@i_1244),w
u2535:

	skipc
	goto	u2531
	goto	u2530
u2531:
	goto	l2161
u2530:
	goto	l2173
	
l2159:	
	goto	l2173
	line	65
	
l708:	
	line	66
	
l2161:	
;STEPPER7SEG.C: 65: {
;STEPPER7SEG.C: 66: PORTC=A[i];
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@i_1244),w
	movwf	(??_main+0)+0
	addwf	(??_main+0)+0,w
	addlw	main@A&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(7)	;volatile
	line	67
	
l2163:	
;STEPPER7SEG.C: 67: delay(5000);
	movlw	low(01388h)
	movwf	(?_delay)
	movlw	high(01388h)
	movwf	((?_delay))+1
	fcall	_delay
	line	68
	
l2165:	
;STEPPER7SEG.C: 68: PORTB=0X09;
	movlw	(09h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(6)	;volatile
	line	69
	
l2167:	
;STEPPER7SEG.C: 69: delay(1000);
	movlw	low(03E8h)
	movwf	(?_delay)
	movlw	high(03E8h)
	movwf	((?_delay))+1
	fcall	_delay
	line	64
	
l2169:	
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	addwf	(main@i_1244),f
	skipnc
	incf	(main@i_1244+1),f
	movlw	high(01h)
	addwf	(main@i_1244+1),f
	
l2171:	
	movf	(main@i_1244+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(06h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2545
	movlw	low(06h)
	subwf	(main@i_1244),w
u2545:

	skipc
	goto	u2541
	goto	u2540
u2541:
	goto	l2161
u2540:
	goto	l2173
	
l709:	
	line	13
	
l2173:	
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	addwf	(main@i),f
	skipnc
	incf	(main@i+1),f
	movlw	high(01h)
	addwf	(main@i+1),f
	
l2175:	
	movf	(main@i+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(08h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2555
	movlw	low(08h)
	subwf	(main@i),w
u2555:

	skipc
	goto	u2551
	goto	u2550
u2551:
	goto	l2029
u2550:
	goto	l687
	
l693:	
	goto	l687
	line	72
	
l710:	
	line	7
	goto	l687
	
l711:	
	line	73
	
l712:	
	global	start
	ljmp	start
	opt stack 0
GLOBAL	__end_of_main
	__end_of_main:
;; =============== function _main ends ============

	signat	_main,88
	global	_delay
psect	text73,local,class=CODE,delta=2
global __ptext73
__ptext73:

;; *************** function _delay *****************
;; Defined at:
;;		line 76 in file "C:\Users\USER\Desktop\Ancy\PIC\STEPPER&7SEG\STEPPER7SEG.C"
;; Parameters:    Size  Location     Type
;;  a               2    0[COMMON] int 
;; Auto vars:     Size  Location     Type
;;  i               2    3[COMMON] int 
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         2       0       0       0       0
;;      Locals:         2       0       0       0       0
;;      Temps:          1       0       0       0       0
;;      Totals:         5       0       0       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text73
	file	"C:\Users\USER\Desktop\Ancy\PIC\STEPPER&7SEG\STEPPER7SEG.C"
	line	76
	global	__size_of_delay
	__size_of_delay	equ	__end_of_delay-_delay
	
_delay:	
	opt	stack 7
; Regs used in _delay: [wreg+status,2]
	line	78
	
l2015:	
;STEPPER7SEG.C: 77: int i;
;STEPPER7SEG.C: 78: for(i=0;i<=a;i++);
	clrf	(delay@i)
	clrf	(delay@i+1)
	goto	l715
	
l716:	
	
l2017:	
	movlw	low(01h)
	addwf	(delay@i),f
	skipnc
	incf	(delay@i+1),f
	movlw	high(01h)
	addwf	(delay@i+1),f
	
l715:	
	movf	(delay@a+1),w
	xorlw	80h
	movwf	(??_delay+0)+0
	movf	(delay@i+1),w
	xorlw	80h
	subwf	(??_delay+0)+0,w
	skipz
	goto	u2355
	movf	(delay@i),w
	subwf	(delay@a),w
u2355:

	skipnc
	goto	u2351
	goto	u2350
u2351:
	goto	l2017
u2350:
	goto	l718
	
l717:	
	line	79
	
l718:	
	return
	opt stack 0
GLOBAL	__end_of_delay
	__end_of_delay:
;; =============== function _delay ends ============

	signat	_delay,4216
psect	text74,local,class=CODE,delta=2
global __ptext74
__ptext74:
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp
	end
