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
# 4 "D:\PIC\PIC16F877A\PIC\SPI\SPI.c"
	psect config,class=CONFIG,delta=2 ;#
# 4 "D:\PIC\PIC16F877A\PIC\SPI\SPI.c"
	dw 0xFFFD & 0xFFFB & 0xFFFF & 0xFFBF & 0xFF7F ;#
	FNCALL	_main,_SPI_Master_Init
	FNCALL	_main,_SPI_Write
	FNCALL	_main,_Custom_Delay_ms
	FNROOT	_main
	global	_SSPBUF
psect	text72,local,class=CODE,delta=2
global __ptext72
__ptext72:
_SSPBUF	set	19
	global	_CKP
_CKP	set	164
	global	_SSPEN
_SSPEN	set	165
	global	_SSPM0
_SSPM0	set	160
	global	_SSPM1
_SSPM1	set	161
	global	_SSPM2
_SSPM2	set	162
	global	_SSPM3
_SSPM3	set	163
	global	_BF
_BF	set	1184
	global	_CKE
_CKE	set	1190
	global	_SMP
_SMP	set	1191
	global	_TRISC3
_TRISC3	set	1083
	global	_TRISC4
_TRISC4	set	1084
	global	_TRISC5
_TRISC5	set	1085
	file	"SPI.as"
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
	global	?_Custom_Delay_ms
?_Custom_Delay_ms:	; 0 bytes @ 0x0
	global	?_SPI_Master_Init
?_SPI_Master_Init:	; 0 bytes @ 0x0
	global	??_SPI_Master_Init
??_SPI_Master_Init:	; 0 bytes @ 0x0
	global	?_SPI_Write
?_SPI_Write:	; 0 bytes @ 0x0
	global	??_SPI_Write
??_SPI_Write:	; 0 bytes @ 0x0
	global	?_main
?_main:	; 0 bytes @ 0x0
	global	Custom_Delay_ms@ms
Custom_Delay_ms@ms:	; 2 bytes @ 0x0
	ds	1
	global	SPI_Write@flush_buffer
SPI_Write@flush_buffer:	; 1 bytes @ 0x1
	ds	1
	global	??_Custom_Delay_ms
??_Custom_Delay_ms:	; 0 bytes @ 0x2
	global	SPI_Write@data
SPI_Write@data:	; 1 bytes @ 0x2
	ds	1
	global	Custom_Delay_ms@i
Custom_Delay_ms@i:	; 2 bytes @ 0x3
	ds	2
	global	Custom_Delay_ms@j
Custom_Delay_ms@j:	; 1 bytes @ 0x5
	ds	1
	global	??_main
??_main:	; 0 bytes @ 0x6
;;Data sizes: Strings 0, constant 0, data 0, bss 0, persistent 0 stack 0
;;Auto spaces:   Size  Autos    Used
;; COMMON          14      6       6
;; BANK0           80      0       0
;; BANK1           80      0       0
;; BANK3           96      0       0
;; BANK2           96      0       0

;;
;; Pointer list with targets:



;;
;; Critical Paths under _main in COMMON
;;
;;   _main->_Custom_Delay_ms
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
;;Main: autosize = 0, tempsize = 0, incstack = 0, save=0
;;

;;
;;Call Graph Tables:
;;
;; ---------------------------------------------------------------------------------
;; (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;; ---------------------------------------------------------------------------------
;; (0) _main                                                 0     0      0      75
;;                    _SPI_Master_Init
;;                          _SPI_Write
;;                    _Custom_Delay_ms
;; ---------------------------------------------------------------------------------
;; (1) _SPI_Write                                            3     3      0      15
;;                                              0 COMMON     3     3      0
;; ---------------------------------------------------------------------------------
;; (1) _SPI_Master_Init                                      0     0      0       0
;; ---------------------------------------------------------------------------------
;; (1) _Custom_Delay_ms                                      6     4      2      60
;;                                              0 COMMON     6     4      2
;; ---------------------------------------------------------------------------------
;; Estimated maximum stack depth 1
;; ---------------------------------------------------------------------------------

;; Call Graph Graphs:

;; _main (ROOT)
;;   _SPI_Master_Init
;;   _SPI_Write
;;   _Custom_Delay_ms
;;

;; Address spaces:

;;Name               Size   Autos  Total    Cost      Usage
;;BITCOMMON            E      0       0       0        0.0%
;;EEDATA             100      0       0       0        0.0%
;;NULL                 0      0       0       0        0.0%
;;CODE                 0      0       0       0        0.0%
;;COMMON               E      6       6       1       42.9%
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
;;		line 44 in file "D:\PIC\PIC16F877A\PIC\SPI\SPI.c"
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
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels required when called:    1
;; This function calls:
;;		_SPI_Master_Init
;;		_SPI_Write
;;		_Custom_Delay_ms
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext
	file	"D:\PIC\PIC16F877A\PIC\SPI\SPI.c"
	line	44
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
	opt	stack 7
; Regs used in _main: [wreg+status,2+status,0+pclath+cstack]
	line	45
	
l1858:	
;SPI.c: 45: SPI_Master_Init();
	fcall	_SPI_Master_Init
	goto	l1860
	line	47
;SPI.c: 47: while(1) {
	
l702:	
	line	48
	
l1860:	
;SPI.c: 48: SPI_Write(0x0A);
	movlw	(0Ah)
	fcall	_SPI_Write
	line	49
	
l1862:	
;SPI.c: 49: Custom_Delay_ms(200);
	movlw	low(0C8h)
	movwf	(?_Custom_Delay_ms)
	movlw	high(0C8h)
	movwf	((?_Custom_Delay_ms))+1
	fcall	_Custom_Delay_ms
	line	51
	
l1864:	
;SPI.c: 51: SPI_Write(0x55);
	movlw	(055h)
	fcall	_SPI_Write
	line	52
	
l1866:	
;SPI.c: 52: Custom_Delay_ms(200);
	movlw	low(0C8h)
	movwf	(?_Custom_Delay_ms)
	movlw	high(0C8h)
	movwf	((?_Custom_Delay_ms))+1
	fcall	_Custom_Delay_ms
	line	54
	
l1868:	
;SPI.c: 54: SPI_Write(0xF0);
	movlw	(0F0h)
	fcall	_SPI_Write
	line	55
	
l1870:	
;SPI.c: 55: Custom_Delay_ms(200);
	movlw	low(0C8h)
	movwf	(?_Custom_Delay_ms)
	movlw	high(0C8h)
	movwf	((?_Custom_Delay_ms))+1
	fcall	_Custom_Delay_ms
	goto	l1860
	line	56
	
l703:	
	line	47
	goto	l1860
	
l704:	
	line	57
	
l705:	
	global	start
	ljmp	start
	opt stack 0
GLOBAL	__end_of_main
	__end_of_main:
;; =============== function _main ends ============

	signat	_main,88
	global	_SPI_Write
psect	text73,local,class=CODE,delta=2
global __ptext73
__ptext73:

;; *************** function _SPI_Write *****************
;; Defined at:
;;		line 37 in file "D:\PIC\PIC16F877A\PIC\SPI\SPI.c"
;; Parameters:    Size  Location     Type
;;  data            1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  data            1    2[COMMON] unsigned char 
;;  flush_buffer    1    1[COMMON] unsigned char 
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
;;      Locals:         2       0       0       0       0
;;      Temps:          1       0       0       0       0
;;      Totals:         3       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text73
	file	"D:\PIC\PIC16F877A\PIC\SPI\SPI.c"
	line	37
	global	__size_of_SPI_Write
	__size_of_SPI_Write	equ	__end_of_SPI_Write-_SPI_Write
	
_SPI_Write:	
	opt	stack 7
; Regs used in _SPI_Write: [wreg]
;SPI_Write@data stored from wreg
	line	39
	movwf	(SPI_Write@data)
	
l1088:	
;SPI.c: 38: char flush_buffer;
;SPI.c: 39: SSPBUF = data;
	movf	(SPI_Write@data),w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(19)	;volatile
	line	40
;SPI.c: 40: while(!BF);
	goto	l696
	
l697:	
	
l696:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	btfss	(1184/8)^080h,(1184)&7
	goto	u41
	goto	u40
u41:
	goto	l696
u40:
	goto	l1090
	
l698:	
	line	41
	
l1090:	
;SPI.c: 41: flush_buffer = SSPBUF;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(19),w	;volatile
	movwf	(??_SPI_Write+0)+0
	movf	(??_SPI_Write+0)+0,w
	movwf	(SPI_Write@flush_buffer)
	line	42
	
l699:	
	return
	opt stack 0
GLOBAL	__end_of_SPI_Write
	__end_of_SPI_Write:
;; =============== function _SPI_Write ends ============

	signat	_SPI_Write,4216
	global	_SPI_Master_Init
psect	text74,local,class=CODE,delta=2
global __ptext74
__ptext74:

;; *************** function _SPI_Master_Init *****************
;; Defined at:
;;		line 18 in file "D:\PIC\PIC16F877A\PIC\SPI\SPI.c"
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
psect	text74
	file	"D:\PIC\PIC16F877A\PIC\SPI\SPI.c"
	line	18
	global	__size_of_SPI_Master_Init
	__size_of_SPI_Master_Init	equ	__end_of_SPI_Master_Init-_SPI_Master_Init
	
_SPI_Master_Init:	
	opt	stack 7
; Regs used in _SPI_Master_Init: []
	line	20
	
l1086:	
;SPI.c: 20: TRISC3 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	bcf	(1083/8)^080h,(1083)&7
	line	21
;SPI.c: 21: TRISC4 = 1;
	bsf	(1084/8)^080h,(1084)&7
	line	22
;SPI.c: 22: TRISC5 = 0;
	bcf	(1085/8)^080h,(1085)&7
	line	25
;SPI.c: 25: SMP = 0;
	bcf	(1191/8)^080h,(1191)&7
	line	26
;SPI.c: 26: CKE = 1;
	bsf	(1190/8)^080h,(1190)&7
	line	29
;SPI.c: 29: CKP = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bcf	(164/8),(164)&7
	line	30
;SPI.c: 30: SSPM3 = 0;
	bcf	(163/8),(163)&7
	line	31
;SPI.c: 31: SSPM2 = 0;
	bcf	(162/8),(162)&7
	line	32
;SPI.c: 32: SSPM1 = 0;
	bcf	(161/8),(161)&7
	line	33
;SPI.c: 33: SSPM0 = 0;
	bcf	(160/8),(160)&7
	line	34
;SPI.c: 34: SSPEN = 1;
	bsf	(165/8),(165)&7
	line	35
	
l693:	
	return
	opt stack 0
GLOBAL	__end_of_SPI_Master_Init
	__end_of_SPI_Master_Init:
;; =============== function _SPI_Master_Init ends ============

	signat	_SPI_Master_Init,88
	global	_Custom_Delay_ms
psect	text75,local,class=CODE,delta=2
global __ptext75
__ptext75:

;; *************** function _Custom_Delay_ms *****************
;; Defined at:
;;		line 7 in file "D:\PIC\PIC16F877A\PIC\SPI\SPI.c"
;; Parameters:    Size  Location     Type
;;  ms              2    0[COMMON] unsigned int 
;; Auto vars:     Size  Location     Type
;;  i               2    3[COMMON] unsigned int 
;;  j               1    5[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         2       0       0       0       0
;;      Locals:         3       0       0       0       0
;;      Temps:          1       0       0       0       0
;;      Totals:         6       0       0       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text75
	file	"D:\PIC\PIC16F877A\PIC\SPI\SPI.c"
	line	7
	global	__size_of_Custom_Delay_ms
	__size_of_Custom_Delay_ms	equ	__end_of_Custom_Delay_ms-_Custom_Delay_ms
	
_Custom_Delay_ms:	
	opt	stack 7
; Regs used in _Custom_Delay_ms: [wreg+status,2+status,0]
	line	10
	
l1074:	
;SPI.c: 8: unsigned int i;
;SPI.c: 9: unsigned char j;
;SPI.c: 10: for(i = 0; i < ms; i++) {
	clrf	(Custom_Delay_ms@i)
	clrf	(Custom_Delay_ms@i+1)
	goto	l685
	
l686:	
	line	12
;SPI.c: 12: for(j = 0; j < 110; j++) {
	clrf	(Custom_Delay_ms@j)
	
l1076:	
	movlw	(06Eh)
	subwf	(Custom_Delay_ms@j),w
	skipc
	goto	u11
	goto	u10
u11:
	goto	l687
u10:
	goto	l1084
	
l1078:	
	goto	l1084
	
l687:	
	line	13
# 13 "D:\PIC\PIC16F877A\PIC\SPI\SPI.c"
nop ;#
psect	text75
	line	12
	
l1080:	
	movlw	(01h)
	movwf	(??_Custom_Delay_ms+0)+0
	movf	(??_Custom_Delay_ms+0)+0,w
	addwf	(Custom_Delay_ms@j),f
	
l1082:	
	movlw	(06Eh)
	subwf	(Custom_Delay_ms@j),w
	skipc
	goto	u21
	goto	u20
u21:
	goto	l687
u20:
	goto	l1084
	
l688:	
	line	10
	
l1084:	
	movlw	low(01h)
	addwf	(Custom_Delay_ms@i),f
	skipnc
	incf	(Custom_Delay_ms@i+1),f
	movlw	high(01h)
	addwf	(Custom_Delay_ms@i+1),f
	
l685:	
	movf	(Custom_Delay_ms@ms+1),w
	subwf	(Custom_Delay_ms@i+1),w
	skipz
	goto	u35
	movf	(Custom_Delay_ms@ms),w
	subwf	(Custom_Delay_ms@i),w
u35:
	skipc
	goto	u31
	goto	u30
u31:
	goto	l686
u30:
	goto	l690
	
l689:	
	line	16
	
l690:	
	return
	opt stack 0
GLOBAL	__end_of_Custom_Delay_ms
	__end_of_Custom_Delay_ms:
;; =============== function _Custom_Delay_ms ends ============

	signat	_Custom_Delay_ms,4216
psect	text76,local,class=CODE,delta=2
global __ptext76
__ptext76:
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp
	end
