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
	global	_PORTC
psect	maintext,global,class=CODE,delta=2
global __pmaintext
__pmaintext:
_PORTC	set	7
	global	_TRISC
_TRISC	set	135
	file	"LED_ALTERNATE.as"
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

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
	ds	1
	global	main@i
main@i:	; 2 bytes @ 0x6
	ds	2
	global	main@i_1233
main@i_1233:	; 2 bytes @ 0x8
	ds	2
;;Data sizes: Strings 0, constant 0, data 0, bss 0, persistent 0 stack 0
;;Auto spaces:   Size  Autos    Used
;; COMMON          14     10      10
;; BANK0           80      0       0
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
;;Main: autosize = 0, tempsize = 1, incstack = 0, save=0
;;

;;
;;Call Graph Tables:
;;
;; ---------------------------------------------------------------------------------
;; (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;; ---------------------------------------------------------------------------------
;; (0) _main                                                 5     5      0     120
;;                                              5 COMMON     5     5      0
;;                              _delay
;; ---------------------------------------------------------------------------------
;; (1) _delay                                                5     3      2      30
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
;;BITCOMMON            E      0       0       0        0.0%
;;EEDATA             100      0       0       0        0.0%
;;NULL                 0      0       0       0        0.0%
;;CODE                 0      0       0       0        0.0%
;;COMMON               E      A       A       1       71.4%
;;BITSFR0              0      0       0       1        0.0%
;;SFR0                 0      0       0       1        0.0%
;;BITSFR1              0      0       0       2        0.0%
;;SFR1                 0      0       0       2        0.0%
;;STACK                0      0       1       2        0.0%
;;ABS                  0      0       0       3        0.0%
;;BITBANK0            50      0       0       4        0.0%
;;BITSFR3              0      0       0       4        0.0%
;;SFR3                 0      0       0       4        0.0%
;;BANK0               50      0       0       5        0.0%
;;BITSFR2              0      0       0       5        0.0%
;;SFR2                 0      0       0       5        0.0%
;;BITBANK1            50      0       0       6        0.0%
;;BANK1               50      0       0       7        0.0%
;;BITBANK3            60      0       0       8        0.0%
;;BANK3               60      0       0       9        0.0%
;;BITBANK2            60      0       0      10        0.0%
;;BANK2               60      0       0      11        0.0%
;;DATA                 0      0       0      12        0.0%

	global	_main
psect	maintext

;; *************** function _main *****************
;; Defined at:
;;		line 6 in file "C:\Users\USER\Desktop\Ancy\PIC\led_alternate.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               2    8[COMMON] int 
;;  i               2    6[COMMON] int 
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 17F/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         4       0       0       0       0
;;      Temps:          1       0       0       0       0
;;      Totals:         5       0       0       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels required when called:    1
;; This function calls:
;;		_delay
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext
	file	"C:\Users\USER\Desktop\Ancy\PIC\led_alternate.c"
	line	6
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
	opt	stack 7
; Regs used in _main: [wreg+status,2+status,0+btemp+1+pclath+cstack]
	line	7
;led_alternate.c: 7: while(1)
	
l687:	
	line	9
	
l1843:	
;led_alternate.c: 8: {
;led_alternate.c: 9: TRISC=0X00;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	clrf	(135)^080h	;volatile
	line	10
	
l1845:	
;led_alternate.c: 10: for(int i=1;i<8;i+=2)
	movlw	low(01h)
	movwf	(main@i)
	movlw	high(01h)
	movwf	((main@i))+1
	
l1847:	
	movf	(main@i+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(08h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2155
	movlw	low(08h)
	subwf	(main@i),w
u2155:

	skipc
	goto	u2151
	goto	u2150
u2151:
	goto	l1851
u2150:
	goto	l1859
	
l1849:	
	goto	l1859
	line	11
	
l688:	
	line	12
	
l1851:	
;led_alternate.c: 11: {
;led_alternate.c: 12: PORTC=(1<<i);
	movlw	(01h)
	movwf	(??_main+0)+0
	incf	(main@i),w
	goto	u2164
u2165:
	clrc
	rlf	(??_main+0)+0,f
u2164:
	addlw	-1
	skipz
	goto	u2165
	movf	0+(??_main+0)+0,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(7)	;volatile
	line	13
	
l1853:	
;led_alternate.c: 13: delay(5000);
	movlw	low(01388h)
	movwf	(?_delay)
	movlw	high(01388h)
	movwf	((?_delay))+1
	fcall	_delay
	line	10
	
l1855:	
	movlw	low(02h)
	addwf	(main@i),f
	skipnc
	incf	(main@i+1),f
	movlw	high(02h)
	addwf	(main@i+1),f
	
l1857:	
	movf	(main@i+1),w
	xorlw	80h
	movwf	btemp+1
	movlw	(high(08h))^80h
	subwf	btemp+1,w
	skipz
	goto	u2175
	movlw	low(08h)
	subwf	(main@i),w
u2175:

	skipc
	goto	u2171
	goto	u2170
u2171:
	goto	l1851
u2170:
	goto	l1859
	
l689:	
	line	15
	
l1859:	
;led_alternate.c: 14: }
;led_alternate.c: 15: for(int i=6;i>=0;i-=2)
	movlw	low(06h)
	movwf	(main@i_1233)
	movlw	high(06h)
	movwf	((main@i_1233))+1
	
l1861:	
	btfss	(main@i_1233+1),7
	goto	u2181
	goto	u2180
u2181:
	goto	l1865
u2180:
	goto	l687
	
l1863:	
	goto	l687
	line	16
	
l690:	
	line	17
	
l1865:	
;led_alternate.c: 16: {
;led_alternate.c: 17: PORTC=(1<<i);
	movlw	(01h)
	movwf	(??_main+0)+0
	incf	(main@i_1233),w
	goto	u2194
u2195:
	clrc
	rlf	(??_main+0)+0,f
u2194:
	addlw	-1
	skipz
	goto	u2195
	movf	0+(??_main+0)+0,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(7)	;volatile
	line	18
	
l1867:	
;led_alternate.c: 18: delay(5000);
	movlw	low(01388h)
	movwf	(?_delay)
	movlw	high(01388h)
	movwf	((?_delay))+1
	fcall	_delay
	line	15
	
l1869:	
	movlw	low(-2)
	addwf	(main@i_1233),f
	skipnc
	incf	(main@i_1233+1),f
	movlw	high(-2)
	addwf	(main@i_1233+1),f
	
l1871:	
	btfss	(main@i_1233+1),7
	goto	u2201
	goto	u2200
u2201:
	goto	l1865
u2200:
	goto	l687
	
l691:	
	goto	l687
	line	20
	
l692:	
	line	7
	goto	l687
	
l693:	
	line	21
	
l694:	
	global	start
	ljmp	start
	opt stack 0
GLOBAL	__end_of_main
	__end_of_main:
;; =============== function _main ends ============

	signat	_main,88
	global	_delay
psect	text55,local,class=CODE,delta=2
global __ptext55
__ptext55:

;; *************** function _delay *****************
;; Defined at:
;;		line 23 in file "C:\Users\USER\Desktop\Ancy\PIC\led_alternate.c"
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
psect	text55
	file	"C:\Users\USER\Desktop\Ancy\PIC\led_alternate.c"
	line	23
	global	__size_of_delay
	__size_of_delay	equ	__end_of_delay-_delay
	
_delay:	
	opt	stack 7
; Regs used in _delay: [wreg+status,2]
	line	25
	
l1073:	
;led_alternate.c: 24: int i;
;led_alternate.c: 25: for(i=0;i<=a;i++);
	clrf	(delay@i)
	clrf	(delay@i+1)
	goto	l697
	
l698:	
	
l1075:	
	movlw	low(01h)
	addwf	(delay@i),f
	skipnc
	incf	(delay@i+1),f
	movlw	high(01h)
	addwf	(delay@i+1),f
	
l697:	
	movf	(delay@a+1),w
	xorlw	80h
	movwf	(??_delay+0)+0
	movf	(delay@i+1),w
	xorlw	80h
	subwf	(??_delay+0)+0,w
	skipz
	goto	u15
	movf	(delay@i),w
	subwf	(delay@a),w
u15:

	skipnc
	goto	u11
	goto	u10
u11:
	goto	l1075
u10:
	goto	l700
	
l699:	
	line	26
	
l700:	
	return
	opt stack 0
GLOBAL	__end_of_delay
	__end_of_delay:
;; =============== function _delay ends ============

	signat	_delay,4216
psect	text56,local,class=CODE,delta=2
global __ptext56
__ptext56:
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp
	end
