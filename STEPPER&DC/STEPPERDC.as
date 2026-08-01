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
	file	"C:\Users\USER\Desktop\Ancy\PIC\STEPPER&DC\STEPDC.C"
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

	line	11

;initializer for main@F1086
	retlw	01h
	retlw	0

	retlw	02h
	retlw	0

	retlw	0
	retlw	0

	global	_PORTB
_PORTB	set	6
	global	_PORTC
_PORTC	set	7
	global	_TRISB
_TRISB	set	134
	global	_TRISC
_TRISC	set	135
	file	"STEPPERDC.as"
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

psect	dataBANK0,class=BANK0,space=1
global __pdataBANK0
__pdataBANK0:
	file	"C:\Users\USER\Desktop\Ancy\PIC\STEPPER&DC\STEPDC.C"
	line	12
main@F1088:
       ds      16

psect	dataBANK0
	file	"C:\Users\USER\Desktop\Ancy\PIC\STEPPER&DC\STEPDC.C"
	line	11
main@F1086:
       ds      6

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
; Initialize objects allocated to BANK0
psect cinit,class=CODE,delta=2
global init_ram, __pidataBANK0
	bcf	status, 7	;select IRP bank0
	movlw low(__pdataBANK0+22)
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
main@A:	; 6 bytes @ 0x10
	ds	6
	global	main@i_1237
main@i_1237:	; 2 bytes @ 0x16
	ds	2
	global	main@i_1238
main@i_1238:	; 2 bytes @ 0x18
	ds	2
	global	main@i
main@i:	; 2 bytes @ 0x1A
	ds	2
;;Data sizes: Strings 0, constant 0, data 22, bss 0, persistent 0 stack 0
;;Auto spaces:   Size  Autos    Used
;; COMMON          14      9       9
;; BANK0           80     28      50
;; BANK1           80      0       0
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
;; (0) _main                                                32    32      0     366
;;                                              5 COMMON     4     4      0
;;                                              0 BANK0     28    28      0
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
;;BANK1               50      0       0       7        0.0%
;;BITBANK1            50      0       0       6        0.0%
;;CODE                 0      0       0       0        0.0%
;;DATA                 0      0      3C      12        0.0%
;;ABS                  0      0      3B       3        0.0%
;;NULL                 0      0       0       0        0.0%
;;STACK                0      0       1       2        0.0%
;;BANK0               50     1C      32       5       62.5%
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
;;		line 6 in file "C:\Users\USER\Desktop\Ancy\PIC\STEPPER&DC\STEPDC.C"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               2   24[BANK0 ] int 
;;  i               2   22[BANK0 ] int 
;;  i               2   26[BANK0 ] int 
;;  B              16    0[BANK0 ] int [8]
;;  A               6   16[BANK0 ] int [3]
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
;;      Locals:         0      28       0       0       0
;;      Temps:          4       0       0       0       0
;;      Totals:         4      28       0       0       0
;;Total ram usage:       32 bytes
;; Hardware stack levels required when called:    1
;; This function calls:
;;		_delay
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext
	file	"C:\Users\USER\Desktop\Ancy\PIC\STEPPER&DC\STEPDC.C"
	line	6
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
	opt	stack 7
; Regs used in _main: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	7
;STEPDC.C: 7: while(1)
	
l687:	
	line	9
	
l1907:	
;STEPDC.C: 8: {
;STEPDC.C: 9: TRISC=0X00;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	clrf	(135)^080h	;volatile
	line	10
;STEPDC.C: 10: TRISB=0X00;
	clrf	(134)^080h	;volatile
	line	11
	
l1909:	
;STEPDC.C: 11: int A[]={0X01,0X02,0X00};
	movlw	(main@A)&0ffh
	movwf	fsr0
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@F1086),w
	bcf	status, 7	;select IRP bank0
	movwf	indf
	incf	fsr0,f
	movf	(main@F1086)+1,w
	movwf	indf
	incf	fsr0,f
	movf	(main@F1086)+2,w
	movwf	indf
	incf	fsr0,f
	movf	(main@F1086)+3,w
	movwf	indf
	incf	fsr0,f
	movf	(main@F1086)+4,w
	movwf	indf
	incf	fsr0,f
	movf	(main@F1086)+5,w
	movwf	indf
	line	12
	
l1911:	
;STEPDC.C: 12: int B[]={0X01,0X03,0X02,0X06,0X04,0X0C,0X08,0X09};
	movlw	(main@B)&0ffh
	movwf	fsr0
	movlw	low(main@F1088)
	movwf	(??_main+0)+0
	movf	fsr0,w
	movwf	((??_main+0)+0+1)
	movlw	16
	movwf	((??_main+0)+0+2)
u2250:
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
	goto	u2250
	line	13
	
l1913:	
;STEPDC.C: 13: for(int i=0;i<=2;i++)
	clrf	(main@i)
	clrf	(main@i+1)
	
l1915:	
	movf	(main@i+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(03h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2265
	movlw	low(03h)
	subwf	(main@i),w
u2265:

	skipc
	goto	u2261
	goto	u2260
u2261:
	goto	l1919
u2260:
	goto	l687
	
l1917:	
	goto	l687
	line	14
	
l692:	
	line	15
	
l1919:	
;STEPDC.C: 14: {
;STEPDC.C: 15: if(A[i]==0x01)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@i),w
	movwf	(??_main+0)+0
	addwf	(??_main+0)+0,w
	addlw	main@A&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(??_main+1)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_main+1)+0+1
	movlw	01h
	xorwf	0+(??_main+1)+0,w
	iorwf	1+(??_main+1)+0,w
	skipz
	goto	u2271
	goto	u2270
u2271:
	goto	l1939
u2270:
	line	17
	
l1921:	
;STEPDC.C: 16: {
;STEPDC.C: 17: for(int i=0;i<=3;i++)
	clrf	(main@i_1237)
	clrf	(main@i_1237+1)
	
l1923:	
	movf	(main@i_1237+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(04h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2285
	movlw	low(04h)
	subwf	(main@i_1237),w
u2285:

	skipc
	goto	u2281
	goto	u2280
u2281:
	goto	l1927
u2280:
	goto	l1939
	
l1925:	
	goto	l1939
	line	18
	
l695:	
	line	19
	
l1927:	
;STEPDC.C: 18: {
;STEPDC.C: 19: PORTC=0X01;
	movlw	(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(7)	;volatile
	line	20
	
l1929:	
;STEPDC.C: 20: delay(5000);
	movlw	low(01388h)
	movwf	(?_delay)
	movlw	high(01388h)
	movwf	((?_delay))+1
	fcall	_delay
	line	21
	
l1931:	
;STEPDC.C: 21: PORTB=B[i];
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@i_1237),w
	movwf	(??_main+0)+0
	addwf	(??_main+0)+0,w
	addlw	main@B&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(6)	;volatile
	line	22
	
l1933:	
;STEPDC.C: 22: delay(1000);
	movlw	low(03E8h)
	movwf	(?_delay)
	movlw	high(03E8h)
	movwf	((?_delay))+1
	fcall	_delay
	line	17
	
l1935:	
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	addwf	(main@i_1237),f
	skipnc
	incf	(main@i_1237+1),f
	movlw	high(01h)
	addwf	(main@i_1237+1),f
	
l1937:	
	movf	(main@i_1237+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(04h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2295
	movlw	low(04h)
	subwf	(main@i_1237),w
u2295:

	skipc
	goto	u2291
	goto	u2290
u2291:
	goto	l1927
u2290:
	goto	l1939
	
l696:	
	goto	l1939
	line	24
	
l694:	
	line	25
	
l1939:	
;STEPDC.C: 23: }
;STEPDC.C: 24: }
;STEPDC.C: 25: if(A[i]==0x02)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@i),w
	movwf	(??_main+0)+0
	addwf	(??_main+0)+0,w
	addlw	main@A&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(??_main+1)+0+0
	incf	fsr0,f
	movf	indf,w
	movwf	(??_main+1)+0+1
	movlw	02h
	xorwf	0+(??_main+1)+0,w
	iorwf	1+(??_main+1)+0,w
	skipz
	goto	u2301
	goto	u2300
u2301:
	goto	l1959
u2300:
	line	27
	
l1941:	
;STEPDC.C: 26: {
;STEPDC.C: 27: for(int i=4;i<=7;i++)
	movlw	low(04h)
	movwf	(main@i_1238)
	movlw	high(04h)
	movwf	((main@i_1238))+1
	
l1943:	
	movf	(main@i_1238+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(08h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2315
	movlw	low(08h)
	subwf	(main@i_1238),w
u2315:

	skipc
	goto	u2311
	goto	u2310
u2311:
	goto	l1947
u2310:
	goto	l1959
	
l1945:	
	goto	l1959
	line	28
	
l698:	
	line	29
	
l1947:	
;STEPDC.C: 28: {
;STEPDC.C: 29: PORTC=0X02;
	movlw	(02h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(7)	;volatile
	line	30
	
l1949:	
;STEPDC.C: 30: delay(5000);
	movlw	low(01388h)
	movwf	(?_delay)
	movlw	high(01388h)
	movwf	((?_delay))+1
	fcall	_delay
	line	31
	
l1951:	
;STEPDC.C: 31: PORTB=B[i];
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(main@i_1238),w
	movwf	(??_main+0)+0
	addwf	(??_main+0)+0,w
	addlw	main@B&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank0
	movf	indf,w
	movwf	(6)	;volatile
	line	32
	
l1953:	
;STEPDC.C: 32: delay(1000);
	movlw	low(03E8h)
	movwf	(?_delay)
	movlw	high(03E8h)
	movwf	((?_delay))+1
	fcall	_delay
	line	27
	
l1955:	
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	addwf	(main@i_1238),f
	skipnc
	incf	(main@i_1238+1),f
	movlw	high(01h)
	addwf	(main@i_1238+1),f
	
l1957:	
	movf	(main@i_1238+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(08h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2325
	movlw	low(08h)
	subwf	(main@i_1238),w
u2325:

	skipc
	goto	u2321
	goto	u2320
u2321:
	goto	l1947
u2320:
	goto	l1959
	
l699:	
	goto	l1959
	line	34
	
l697:	
	line	13
	
l1959:	
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	addwf	(main@i),f
	skipnc
	incf	(main@i+1),f
	movlw	high(01h)
	addwf	(main@i+1),f
	
l1961:	
	movf	(main@i+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(03h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2335
	movlw	low(03h)
	subwf	(main@i),w
u2335:

	skipc
	goto	u2331
	goto	u2330
u2331:
	goto	l1919
u2330:
	goto	l687
	
l693:	
	goto	l687
	line	36
	
l700:	
	line	7
	goto	l687
	
l701:	
	line	37
	
l702:	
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
;;		line 39 in file "C:\Users\USER\Desktop\Ancy\PIC\STEPPER&DC\STEPDC.C"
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
	file	"C:\Users\USER\Desktop\Ancy\PIC\STEPPER&DC\STEPDC.C"
	line	39
	global	__size_of_delay
	__size_of_delay	equ	__end_of_delay-_delay
	
_delay:	
	opt	stack 7
; Regs used in _delay: [wreg+status,2]
	line	41
	
l1903:	
;STEPDC.C: 40: int i;
;STEPDC.C: 41: for(i=0;i<=a;i++);
	clrf	(delay@i)
	clrf	(delay@i+1)
	goto	l705
	
l706:	
	
l1905:	
	movlw	low(01h)
	addwf	(delay@i),f
	skipnc
	incf	(delay@i+1),f
	movlw	high(01h)
	addwf	(delay@i+1),f
	
l705:	
	movf	(delay@a+1),w
	xorlw	80h
	movwf	(??_delay+0)+0
	movf	(delay@i+1),w
	xorlw	80h
	subwf	(??_delay+0)+0,w
	skipz
	goto	u2245
	movf	(delay@i),w
	subwf	(delay@a),w
u2245:

	skipnc
	goto	u2241
	goto	u2240
u2241:
	goto	l1905
u2240:
	goto	l708
	
l707:	
	line	42
	
l708:	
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
