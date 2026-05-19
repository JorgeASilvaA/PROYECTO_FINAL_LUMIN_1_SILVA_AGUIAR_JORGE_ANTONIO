;*********************************************
; ESTUDIANTE:               GRUPO:
; Guardar como : Lumines_Menu.asm
; LUMINES :: Menu Principal
;*********************************************
#start=Emulation Kit.exe#
INCLUDE BIBLIOTECA.TXT

.MODEL SMALL
.STACK
.DATA

;====== MACRO ESPERAR TECLA ==========================
ESPERAR MACRO
    MOV AH,08H
    INT 21H
    CMP AL,27
    JE  FIN
ESPERAR ENDM
;=====================================================

;====== MACRO RETARDO ================================
RETARDO MACRO
LOCAL PAUSA
    MOV CL,0FFh
PAUSA:
    LOOP PAUSA
ENDM
;=====================================================

;====== LOGO ASCII ====================================
logo1  DB " Nx'....,cok0XNXXXXXXXXXXNXXNNXXNNNNNNNNN "
logo2  DB " Nx'........,cok0XNNXXXNNXNNNXNNNNNNNNNNN "
logo3  DB " Nk,............,:ok0KXNNNNNXNNXXNNNNNNNN "
logo4  DB " NKo................,;:ox0XNNXNNXXNNNNNNN "
logo5  DB " NNKo'...................,:ox0XNNXNNNNNNN  "
logo6  DB " XXNXkc,.....................':lxKXNNXXNX  "
logo7  DB " NNNNNX0xl;'.....................;o0NNNXX  "
logo8  DB " N0xOKXNNXKOxl;'...................;kXNNX  "
logo9  DB " Nx'';ldOKXNNNKOxl:'................;ONXX "
logo10 DB " Nx'....';ldOKXNNNX0xdo:,............lXNX "
logo11 DB " Nx'........';cdkKXNNXNX0xoc,........cKNX "
logo12 DB " NO,............';cdkOKXNNNX0xc'.....oXNX "
logo13 DB " NXd'................',cok0XNNXk:...:0NXX  "
logo14 DB " NNXx,....................,cok0X0:.cOXXXX  "
logo15 DB " NXNX0o;......................,coldKXXXXX  "
logo16 DB " NXXNNNKkdc;'....................'cOXXXNX  "
logo17 DB " NOldkKXNNXKkdc;'..................,xXNNX  "
logo18 DB " Nx'..,cdkKXNNXKOdl;'...............,kNXX "
logo19 DB " Nx'......;cdkKXXNXKOkxl:'...........lKNX "
logo20 DB " Nx'..........;kXXXXXXNNKOxl:'.......cKNX "
logo21 DB " Nx'.........,cOXXXXXXXNXXNNXOo;.....oXNX "
logo22 DB " Nx'.....,:ok0XXXXXXXXXXXXXXNNN0c...c0NXX  "
logo23 DB " Nx'.,:ox0XNXXXXXXXXXNNNNNNNNNXNKc'lKNXXX"

;====== PANEL DERECHO: titulo ========================
ptit1   DB '+================================+'
ptit2   DB '|   L U M I N E S  -  1        |'
ptit3   DB '|    M E N U  P R I N C I P A L |'
ptit4   DB '+================================+'

;====== MENU VERTICAL 5 OPCIONES =====================
pmenu1  DB '+================================+'
pmenu2  DB '|   SELECCIONE UNA OPCION:      |'
pmenu3  DB '|                               |'
pmenu4  DB '|  [ 1 ]  ROBOT                 |'
pmenu5  DB '|  [ 2 ]  ESTADO DE ALERTA      |'
pmenu6  DB '|  [ 3 ]  ANALIZAR              |'
pmenu7  DB '|  [ 4 ]  IMPRESORA             |'
pmenu8  DB '|  [ 5 ]  SALIR                 |'
pmenu9  DB '|                               |'
pmenuA  DB '+================================+'

;====== OPCIONES RESALTADAS ===========================
psel1   DB '|  [ 1 ]  ROBOT            <<<  |'
psel2   DB '|  [ 2 ]  ESTADO DE ALERTA <<<  |'
psel3   DB '|  [ 3 ]  ANALIZAR         <<<  |'
psel4   DB '|  [ 4 ]  IMPRESORA        <<<  |'
psel5   DB '|  [ 5 ]  SALIR            <<<  |'

;====== MENSAJES =====================================
msj1    DB '| >> MODULO ROBOT ACTIVADO    << |'
msj2    DB '| >> ESTADO DE ALERTA: ON     << |'
msj3    DB '| >> INICIANDO ANALISIS ...   << |'
msj4    DB '| >> IMPRESORA CONECTADA      << |'
msjSal  DB '| >> CERRANDO SISTEMA ...     << |'
msjInv  DB '| !! OPCION NO VALIDA         !! |'

;====== ARCHIVO BATERIA ==============================
nombre_arch DB 'C:\LUMEN-01\Bateria.txt',0
buf_linea   DB 64 DUP(0)
patron_led  DB 0FFh
handle_arch DW 0

;====== LCD: linea 1 (16 chars) ======================
lcd_lin1    DB 'LUMINES-1 SYS   '   ; fija
lcd_lin2    DB 'BAT:            '   ; se rellena con %

.CODE
INICIO:
    MOV AX,@DATA
    MOV DS,AX
    MOV ES,AX

;======================================================
PANTALLA:
;======================================================
    MOV AH,6
    MOV AL,0
    MOV BH,17H
    MOV CH,0
    MOV CL,0
    MOV DH,24
    MOV DL,79
    INT 10H

    IMP_COLOR logo1, 43,0,0,1, 0,1EH
    IMP_COLOR logo2, 43,0,0,2, 0,1EH
    IMP_COLOR logo3, 43,0,0,3, 0,1EH
    IMP_COLOR logo4, 43,0,0,4, 0,1EH
    IMP_COLOR logo5, 43,0,0,5, 0,1EH
    IMP_COLOR logo6, 43,0,0,6, 0,1EH
    IMP_COLOR logo7, 43,0,0,7, 0,1EH
    IMP_COLOR logo8, 43,0,0,8, 0,1EH
    IMP_COLOR logo9, 43,0,0,9, 0,1EH
    IMP_COLOR logo10,43,0,0,10,0,1EH
    IMP_COLOR logo11,43,0,0,11,0,1EH
    IMP_COLOR logo12,43,0,0,12,0,1EH
    IMP_COLOR logo13,43,0,0,13,0,1EH
    IMP_COLOR logo14,43,0,0,14,0,1EH
    IMP_COLOR logo15,43,0,0,15,0,1EH
    IMP_COLOR logo16,43,0,0,16,0,1EH
    IMP_COLOR logo17,43,0,0,17,0,1EH
    IMP_COLOR logo18,43,0,0,18,0,1EH
    IMP_COLOR logo19,43,0,0,19,0,1EH
    IMP_COLOR logo20,43,0,0,20,0,1EH
    IMP_COLOR logo21,43,0,0,21,0,1EH
    IMP_COLOR logo22,43,0,0,22,0,1EH
    IMP_COLOR logo23,43,0,0,23,0,1EH

    IMP_COLOR ptit1,34,0,0,2,45,1EH
    IMP_COLOR ptit2,34,0,0,3,45,1FH
    IMP_COLOR ptit3,34,0,0,4,45,1FH
    IMP_COLOR ptit4,34,0,0,5,45,1EH

    IMP_COLOR pmenu1,34,0,0,6, 45,1EH
    IMP_COLOR pmenu2,34,0,0,7, 45,1FH
    IMP_COLOR pmenu3,34,0,0,8, 45,1EH
    IMP_COLOR pmenu4,34,0,0,9, 45,1BH
    IMP_COLOR pmenu5,34,0,0,10,45,1BH
    IMP_COLOR pmenu6,34,0,0,11,45,1BH
    IMP_COLOR pmenu7,34,0,0,12,45,1BH
    IMP_COLOR pmenu8,34,0,0,13,45,1BH
    IMP_COLOR pmenu9,34,0,0,14,45,1EH
    IMP_COLOR pmenuA,34,0,0,15,45,1EH

    ;=== Leer Bateria.txt ===
    CALL LEER_BATERIA

    ;=== LCD fila 1: LUMINES-1 SYS ===
    MOV SI, OFFSET lcd_lin1
    MOV DX, 2040H
    CALL ESCRIBIR_LCD

    ;=== LCD fila 2: BAT: XX.XX% ===
    MOV SI, OFFSET lcd_lin2
    MOV DX, 2050H
    CALL ESCRIBIR_LCD

    ;=== LEDs: sacar patron al puerto 2070H ===
    MOV AL, patron_led
    MOV DX, 2070H
    OUT DX, AL

;======================================================
ELEGIR:
;======================================================
    cursor 9,45,0
    MOV AH,08H
    INT 21H

    CMP AL,'1'
    JE  OPC1
    CMP AL,'2'
    JE  OPC2
    CMP AL,'3'
    JE  OPC3
    CMP AL,'4'
    JE  OPC4
    CMP AL,'5'
    JE  OPC5
    IMP_COLOR msjInv,34,0,0,20,45,4EH
    JMP ELEGIR

;======================================================
OPC1:
;======================================================
    IMP_COLOR psel1,34,0,0,9,45,1AH
    IMP_COLOR msj1,34,0,0,20,45,1AH
    ESPERAR
    JMP PANTALLA

;======================================================
OPC2:
;======================================================
    IMP_COLOR psel2,34,0,0,10,45,4EH
    IMP_COLOR msj2,34,0,0,20,45,4EH
    ESPERAR
    JMP PANTALLA

;======================================================
OPC3:
;======================================================
    IMP_COLOR psel3,34,0,0,11,45,1BH
    IMP_COLOR msj3,34,0,0,20,45,1BH
    ESPERAR
    JMP PANTALLA

;======================================================
OPC4:
;======================================================
    IMP_COLOR psel4,34,0,0,12,45,1EH
    IMP_COLOR msj4,34,0,0,20,45,1EH
    ESPERAR
    JMP PANTALLA

;======================================================
OPC5:
;======================================================
    IMP_COLOR psel5,34,0,0,13,45,4EH
    IMP_COLOR msjSal,34,0,0,20,45,4EH
    RETARDO
    RETARDO
    RETARDO
    JMP FIN

;======================================================
; LEER_BATERIA
; Lee patron_led y rellena lcd_lin2 con porcentaje
;======================================================
LEER_BATERIA PROC NEAR
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI

    ; Abrir archivo
    MOV AH, 3DH
    MOV AL, 0
    LEA DX, nombre_arch
    INT 21H
    JC  LB_FIN
    MOV handle_arch, AX

    ; Leer 4 lineas buscando PATRON= y PORCENTAJE=
    MOV CX, 10          ; maximo 10 lineas
LB_LOOP:
    PUSH CX
    CALL LEER_LINEA
    POP  CX

    ; Revisar si es PATRON=
    LEA  SI, buf_linea
    CMP  BYTE PTR [SI],   'P'
    JNE  REVISAR_PORC
    CMP  BYTE PTR [SI+1], 'A'
    JNE  REVISAR_PORC
    CMP  BYTE PTR [SI+2], 'T'
    JNE  REVISAR_PORC
    CMP  BYTE PTR [SI+3], 'R'
    JNE  REVISAR_PORC
    CMP  BYTE PTR [SI+4], 'O'
    JNE  REVISAR_PORC
    CMP  BYTE PTR [SI+5], 'N'
    JNE  REVISAR_PORC
    CMP  BYTE PTR [SI+6], '='
    JNE  REVISAR_PORC
    ; Convertir numero desde [SI+7]
    ADD  SI, 7
    CALL ASCII_A_BYTE
    MOV  patron_led, AL
    JMP  SIGUIENTE_LINEA

REVISAR_PORC:
    ; Revisar si es PORCENTAJE=
    LEA  SI, buf_linea
    CMP  BYTE PTR [SI],   'P'
    JNE  SIGUIENTE_LINEA
    CMP  BYTE PTR [SI+1], 'O'
    JNE  SIGUIENTE_LINEA
    CMP  BYTE PTR [SI+2], 'R'
    JNE  SIGUIENTE_LINEA
    CMP  BYTE PTR [SI+3], 'C'
    JNE  SIGUIENTE_LINEA
    CMP  BYTE PTR [SI+10],'='
    JNE  SIGUIENTE_LINEA
    ; Copiar valor al LCD linea 2 desde posicion 5
    ADD  SI, 11         ; apuntar al valor
    LEA  DI, lcd_lin2+5 ; "BAT: " = 5 chars
    MOV  CX, 8          ; copiar hasta 8 chars (XX.XX%)
COPY_PORC:
    MOV  AL, [SI]
    CMP  AL, 0
    JE   COPY_FIN
    CMP  AL, 0DH
    JE   COPY_FIN
    CMP  AL, 0AH
    JE   COPY_FIN
    MOV  [DI], AL
    INC  SI
    INC  DI
    LOOP COPY_PORC
COPY_FIN:
    MOV  BYTE PTR [DI], '%'
    INC  DI
    ; Rellenar resto con espacios hasta posicion 16
    LEA  AX, lcd_lin2
    ADD  AX, 16
FILL_SPC:
    CMP  DI, AX
    JAE  SIGUIENTE_LINEA
    MOV  BYTE PTR [DI], ' '
    INC  DI
    JMP  FILL_SPC

SIGUIENTE_LINEA:
    LOOP LB_LOOP

    ; Cerrar archivo
    MOV AH, 3EH
    MOV BX, handle_arch
    INT 21H

LB_FIN:
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
LEER_BATERIA ENDP

;======================================================
; ASCII_A_BYTE
; SI apunta a string numerico, devuelve valor en AL
;======================================================
ASCII_A_BYTE PROC NEAR
    PUSH BX
    PUSH CX
    MOV  AX, 0
    MOV  BX, 10
CONV_LOOP:
    MOV  CL, [SI]
    CMP  CL, 0DH
    JE   CONV_FIN
    CMP  CL, 0AH
    JE   CONV_FIN
    CMP  CL, 0
    JE   CONV_FIN
    CMP  CL, '0'
    JB   CONV_FIN
    CMP  CL, '9'
    JA   CONV_FIN
    SUB  CL, '0'
    MUL  BX
    ADD  AL, CL
    INC  SI
    JMP  CONV_LOOP
CONV_FIN:
    POP BX  
    POP CX
    RET
ASCII_A_BYTE ENDP

;======================================================
; LEER_LINEA
; Lee una linea del archivo handle_arch a buf_linea
;======================================================
LEER_LINEA PROC NEAR
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH DI

    LEA  DI, buf_linea
    MOV  CX, 63
LEER_CHAR:
    MOV  AH, 3FH
    MOV  BX, handle_arch
    MOV  CX, 1
    LEA  DX, [DI]
    INT  21H
    JC   LINEA_FIN
    CMP  AX, 0
    JE   LINEA_FIN
    CMP  BYTE PTR [DI], 0AH
    JE   LINEA_FIN
    CMP  BYTE PTR [DI], 0DH
    JE   LEER_CHAR
    INC  DI
    LOOP LEER_CHAR
LINEA_FIN:
    MOV  BYTE PTR [DI], 0
    POP  DI
    POP  DX
    POP  CX
    POP  BX
    POP  AX
    RET
LEER_LINEA ENDP

;======================================================
; ESCRIBIR_LCD
; SI = cadena 16 chars, DX = puerto inicial
;======================================================
ESCRIBIR_LCD PROC NEAR
    PUSH AX
    PUSH CX
    MOV  CX, 16
LOOP_LCD:
    MOV  AL, [SI]
    OUT  DX, AL
    INC  SI
    INC  DX
    LOOP LOOP_LCD
    POP  CX
    POP  AX
    RET
ESCRIBIR_LCD ENDP

;======================================================
FIN:
;======================================================
    MOV AX,4C00H
    INT 21H
END INICIO