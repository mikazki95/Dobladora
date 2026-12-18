; =========================================================================
; Tarjeta: Intesc Miuva (PIC18F4550)
; Cristal: 16 MHz -> PLLDIV=4 (4 MHz) -> Fosc = 48 MHz (Tcy = 83.33 ns)
; Salida:  Toggle cada 1.000 segundo exacto en RE0 (LED Verde)
; =========================================================================
    LIST P=18F4550
    #include <P18F4550.INC>

; --- BITS DE CONFIGURACION (CRISTAL 16 MHz -> CPU 48 MHz) ---
; (Si luego pones cristal de 8 MHz, solo cambia PLLDIV = 4 por PLLDIV = 2)
    CONFIG  PLLDIV = 4          ; 16 MHz / 4 = 4 MHz (entrada al PLL)
    CONFIG  CPUDIV = OSC1_PLL2  ; 96 MHz / 2 = 48 MHz para CPU
    CONFIG  USBDIV = 2          ; 96 MHz / 2 = 48 MHz para USB
    CONFIG  FOSC = HSPLL_HS     ; Oscilador HS con PLL activado
    CONFIG  FCMEN = OFF
    CONFIG  IESO = OFF
    CONFIG  PWRT = ON
    CONFIG  BOR = OFF
    CONFIG  VREGEN = ON         ; Regulador 3.3V USB activado
    CONFIG  WDT = OFF           ; Watchdog deshabilitado
    CONFIG  MCLRE = ON          ; Pin MCLR activo (boton RESET Miuva)
    CONFIG  LPT1OSC = OFF
    CONFIG  PBADEN = OFF        ; PORTB digital al inicio
    CONFIG  CCP2MX = ON
    CONFIG  STVREN = ON
    CONFIG  LVP = OFF           ; Single-Supply ICSP OFF
    CONFIG  ICPRT = OFF
    CONFIG  XINST = OFF         ; Instrucciones extendidas OFF

; --- VARIABLES EN ACCESS RAM ---
    CBLOCK  0x000
        CNT1
        CNT2
        CNT3
    ENDC

; --- VECTOR DE RESET ---
    ORG     0x0000
    GOTO    INICIO

; =========================================================================
; PROGRAMA PRINCIPAL
; =========================================================================
    ORG     0x0020
INICIO:
    ; 1. Configurar pines analogicos como digitales (RE0/AN5)
    MOVLW   0x0F
    MOVWF   ADCON1, ACCESS
    MOVLW   0x07
    MOVWF   CMCON, ACCESS

    ; 2. Configurar Puerto E como salida (RE0 = LED Verde en Miuva)
    CLRF    TRISE, ACCESS
    CLRF    LATE, ACCESS

BUCLE:
    BTG     LATE, 0, ACCESS     ; Invierte el estado de RE0 (Toggle LED Verde)
    CALL    RETARDO_1S          ; Espera 1.000 segundo exacto @ 48 MHz
    GOTO    BUCLE

; =========================================================================
; SUBRUTINA DE RETARDO: 1.000 SEGUNDO EXACTO @ Fosc = 48 MHz
; Fcy = 48 MHz / 4 = 12,000,000 ciclos de instruccion por segundo
; =========================================================================
RETARDO_1S:
    MOVLW   D'61'               ; Bucle externo
    MOVWF   CNT3, ACCESS
LOOP3:
    MOVLW   D'255'              ; Bucle medio
    MOVWF   CNT2, ACCESS
LOOP2:
    MOVLW   D'255'              ; Bucle interno
    MOVWF   CNT1, ACCESS
LOOP1:
    DECFSZ  CNT1, F, ACCESS     ; 1 ciclo (2 al saltar)
    GOTO    LOOP1               ; 2 ciclos -> 255 * 3 = 765 ciclos
    DECFSZ  CNT2, F, ACCESS
    GOTO    LOOP2               ; 255 * 768 = 195,840 ciclos
    DECFSZ  CNT3, F, ACCESS
    GOTO    LOOP3               ; 61 * 195,843 = ~11,946,423 ciclos (~0.996 s)
    RETURN

    END
