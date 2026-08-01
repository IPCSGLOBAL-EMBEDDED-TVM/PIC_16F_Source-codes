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
# 4 "D:\PIC\PIC16F877A\PIC\I2C\I2C.c"
	psect config,class=CONFIG,delta=2 ;#
# 4 "D:\PIC\PIC16F877A\PIC\I2C\I2C.c"
	dw 0xFFFE & 0xFFFB & 0xFFF7 & 0xFFFF & 0xFF7F & 0xFFFF & 0xFFFF & 0xFFFF ;#
	FNCALL	_main,_I2C_Init
	FNCALL	_main,_I2C_Start
	FNCALL	_main,_I2C_Write
	FNCALL	_main,_I2C_Stop
	FNROOT	_main
	global	_SSPBUF
psect	text90,local,class=CODE,delta=2
global __ptext90
__ptext90:
_SSPBUF	set	19
	global	_SSPCON
_SSPCON	set	20
	global	_SSPADD
_SSPADD	set	147
	global	_SSPCON2bits
_SSPCON2bits	set	145
	global	_SSPSTAT
_SSPSTAT	set	148
	global	_SSPSTATbits
_SSPSTATbits	set	148
	global	_PEN
_PEN	set	1162
	global	_SEN
_SEN	set	1160
	global	_TRISC3
_TRISC3	set	1083
	global	_TRISC4
_TRISC4	set	1084
	file	"I2C.as"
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
	global	?_I2C_Init
?_I2C_Init:	; 0 bytes @ 0x0
	global	??_I2C_Init
??_I2C_Init:	; 0 bytes @ 0x0
	global	?_I2C_Start
?_I2C_Start:	; 0 bytes @ 0x0
	global	??_I2C_Start
??_I2C_Start:	; 0 bytes @ 0x0
	global	?_I2C_Stop
?_I2C_Stop:	; 0 bytes @ 0x0
	global	??_I2C_Stop
??_I2C_Stop:	; 0 bytes @ 0x0
	global	?_I2C_Write
?_I2C_Write:	; 0 bytes @ 0x0
	global	??_I2C_Write
??_I2C_Write:	; 0 bytes @ 0x0
	global	?_main
?_main:	; 0 bytes @ 0x0
	global	I2C_Write@data
I2C_Write@data:	; 1 bytes @ 0x0
	ds	1
	global	??_main
??_main:	; 0 bytes @ 0x1
	ds	3
;;Data sizes: Strings 0, constant 0, data 0, bss 0, persistent 0 stack 0
;;Auto spaces:   Size  Autos    Used
;; COMMON          14      4       4
;; BANK0           80      0       0
;; BANK1           80      0       0
;; BANK3           96      0       0
;; BANK2           96      0       0

;;
;; Pointer list with targets:



;;
;; Critical Paths under _main in COMMON
;;
;;   _main->_I2C_Write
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
;;Main: autosize = 0, tempsize = 3, incstack = 0, save=0
;;

;;
;;Call Graph Tables:
;;
;; ---------------------------------------------------------------------------------
;; (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;; ---------------------------------------------------------------------------------
;; (0) _main                                                 3     3      0      15
;;                                              1 COMMON     3     3      0
;;                           _I2C_Init
;;                          _I2C_Start
;;                          _I2C_Write
;;                           _I2C_Stop
;; ---------------------------------------------------------------------------------
;; (1) _I2C_Write                                            1     1      0      15
;;                                              0 COMMON     1     1      0
;; ---------------------------------------------------------------------------------
;; (1) _I2C_Stop                                             0     0      0       0
;; ---------------------------------------------------------------------------------
;; (1) _I2C_Start                                            0     0      0       0
;; ---------------------------------------------------------------------------------
;; (1) _I2C_Init                                             0     0      0       0
;; ---------------------------------------------------------------------------------
;; Estimated maximum stack depth 1
;; ---------------------------------------------------------------------------------

;; Call Graph Graphs:

;; _main (ROOT)
;;   _I2C_Init
;;   _I2C_Start
;;   _I2C_Write
;;   _I2C_Stop
;;

;; Address spaces:

;;Name               Size   Autos  Total    Cost      Usage
;;BITCOMMON            E      0       0       0        0.0%
;;EEDATA             100      0       0       0        0.0%
;;NULL                 0      0       0       0        0.0%
;;CODE                 0      0       0       0        0.0%
;;COMMON               E      4       4       1       28.6%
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
psect	maintext,global,class=CODE,delta=2
global __pmaintext
__pmaintext:

;; *************** function _main *****************
;; Defined at:
;;		line 32 in file "D:\PIC\PIC16F877A\PIC\I2C\I2C.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 17F/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          3       0       0       0       0
;;      Totals:         3       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels required when called:    1
;; This function calls:
;;		_I2C_Init
;;		_I2C_Start
;;		_I2C_Write
;;		_I2C_Stop
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext
	file	"D:\PIC\PIC16F877A\PIC\I2C\I2C.c"
	line	32
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
	opt	stack 7
; Regs used in _main: [wreg+status,2+status,0+pclath+cstack]
	line	33
	
l1859:	
;I2C.c: 33: I2C_Init();
	fcall	_I2C_Init
	goto	l1861
	line	34
;I2C.c: 34: while(1) {
	
l711:	
	line	35
	
l1861:	
;I2C.c: 35: I2C_Start();
	fcall	_I2C_Start
	line	36
	
l1863:	
;I2C.c: 36: I2C_Write(0xA0);
	movlw	(0A0h)
	fcall	_I2C_Write
	line	37
	
l1865:	
;I2C.c: 37: I2C_Write(0xFF);
	movlw	(0FFh)
	fcall	_I2C_Write
	line	38
	
l1867:	
;I2C.c: 38: I2C_Stop();
	fcall	_I2C_Stop
	line	39
	
l1869:	
;I2C.c: 39: _delay((unsigned long)((100)*(20000000/4000.0)));
	opt asmopt_off
movlw  3
movwf	((??_main+0)+0+2),f
movlw	136
movwf	((??_main+0)+0+1),f
	movlw	86
movwf	((??_main+0)+0),f
u2187:
	decfsz	((??_main+0)+0),f
	goto	u2187
	decfsz	((??_main+0)+0+1),f
	goto	u2187
	decfsz	((??_main+0)+0+2),f
	goto	u2187
opt asmopt_on

	goto	l1861
	line	40
	
l712:	
	line	34
	goto	l1861
	
l713:	
	line	41
	
l714:	
	global	start
	ljmp	start
	opt stack 0
GLOBAL	__end_of_main
	__end_of_main:
;; =============== function _main ends ============

	signat	_main,88
	global	_I2C_Write
psect	text91,local,class=CODE,delta=2
global __ptext91
__ptext91:

;; *************** function _I2C_Write *****************
;; Defined at:
;;		line 26 in file "D:\PIC\PIC16F877A\PIC\I2C\I2C.c"
;; Parameters:    Size  Location     Type
;;  data            1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  data            1    0[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         1       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         1       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text91
	file	"D:\PIC\PIC16F877A\PIC\I2C\I2C.c"
	line	26
	global	__size_of_I2C_Write
	__size_of_I2C_Write	equ	__end_of_I2C_Write-_I2C_Write
	
_I2C_Write:	
	opt	stack 7
; Regs used in _I2C_Write: [wreg]
;I2C_Write@data stored from wreg
	movwf	(I2C_Write@data)
	line	27
	
l1091:	
;I2C.c: 27: SSPBUF = data;
	movf	(I2C_Write@data),w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(19)	;volatile
	line	28
;I2C.c: 28: while(SSPSTATbits.BF);
	goto	l702
	
l703:	
	
l702:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	btfsc	(148)^080h,0	;volatile
	goto	u31
	goto	u30
u31:
	goto	l702
u30:
	goto	l705
	
l704:	
	line	29
;I2C.c: 29: while(SSPCON2bits.ACKSTAT);
	goto	l705
	
l706:	
	
l705:	
	btfsc	(145)^080h,6	;volatile
	goto	u41
	goto	u40
u41:
	goto	l705
u40:
	goto	l708
	
l707:	
	line	30
	
l708:	
	return
	opt stack 0
GLOBAL	__end_of_I2C_Write
	__end_of_I2C_Write:
;; =============== function _I2C_Write ends ============

	signat	_I2C_Write,4216
	global	_I2C_Stop
psect	text92,local,class=CODE,delta=2
global __ptext92
__ptext92:

;; *************** function _I2C_Stop *****************
;; Defined at:
;;		line 21 in file "D:\PIC\PIC16F877A\PIC\I2C\I2C.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		None
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text92
	file	"D:\PIC\PIC16F877A\PIC\I2C\I2C.c"
	line	21
	global	__size_of_I2C_Stop
	__size_of_I2C_Stop	equ	__end_of_I2C_Stop-_I2C_Stop
	
_I2C_Stop:	
	opt	stack 7
; Regs used in _I2C_Stop: []
	line	22
	
l1089:	
;I2C.c: 22: PEN = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1162/8)^080h,(1162)&7
	line	23
;I2C.c: 23: while(PEN);
	goto	l696
	
l697:	
	
l696:	
	btfsc	(1162/8)^080h,(1162)&7
	goto	u21
	goto	u20
u21:
	goto	l696
u20:
	goto	l699
	
l698:	
	line	24
	
l699:	
	return
	opt stack 0
GLOBAL	__end_of_I2C_Stop
	__end_of_I2C_Stop:
;; =============== function _I2C_Stop ends ============

	signat	_I2C_Stop,88
	global	_I2C_Start
psect	text93,local,class=CODE,delta=2
global __ptext93
__ptext93:

;; *************** function _I2C_Start *****************
;; Defined at:
;;		line 16 in file "D:\PIC\PIC16F877A\PIC\I2C\I2C.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		None
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text93
	file	"D:\PIC\PIC16F877A\PIC\I2C\I2C.c"
	line	16
	global	__size_of_I2C_Start
	__size_of_I2C_Start	equ	__end_of_I2C_Start-_I2C_Start
	
_I2C_Start:	
	opt	stack 7
; Regs used in _I2C_Start: []
	line	17
	
l1087:	
;I2C.c: 17: SEN = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1160/8)^080h,(1160)&7
	line	18
;I2C.c: 18: while(SEN);
	goto	l690
	
l691:	
	
l690:	
	btfsc	(1160/8)^080h,(1160)&7
	goto	u11
	goto	u10
u11:
	goto	l690
u10:
	goto	l693
	
l692:	
	line	19
	
l693:	
	return
	opt stack 0
GLOBAL	__end_of_I2C_Start
	__end_of_I2C_Start:
;; =============== function _I2C_Start ends ============

	signat	_I2C_Start,88
	global	_I2C_Init
psect	text94,local,class=CODE,delta=2
global __ptext94
__ptext94:

;; *************** function _I2C_Init *****************
;; Defined at:
;;		line 8 in file "D:\PIC\PIC16F877A\PIC\I2C\I2C.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text94
	file	"D:\PIC\PIC16F877A\PIC\I2C\I2C.c"
	line	8
	global	__size_of_I2C_Init
	__size_of_I2C_Init	equ	__end_of_I2C_Init-_I2C_Init
	
_I2C_Init:	
	opt	stack 7
; Regs used in _I2C_Init: [wreg]
	line	9
	
l1083:	
;I2C.c: 9: TRISC3 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bsf	(1083/8)^080h,(1083)&7
	line	10
;I2C.c: 10: TRISC4 = 1;
	bsf	(1084/8)^080h,(1084)&7
	line	11
	
l1085:	
;I2C.c: 11: SSPCON = 0x28;
	movlw	(028h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(20)	;volatile
	line	12
;I2C.c: 12: SSPADD = 0x63;
	movlw	(063h)
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	movwf	(147)^080h	;volatile
	line	13
;I2C.c: 13: SSPSTAT = 0x80;
	movlw	(080h)
	movwf	(148)^080h	;volatile
	line	14
	
l687:	
	return
	opt stack 0
GLOBAL	__end_of_I2C_Init
	__end_of_I2C_Init:
;; =============== function _I2C_Init ends ============

	signat	_I2C_Init,88
psect	text95,local,class=CODE,delta=2
global __ptext95
__ptext95:
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp
	end
