; ------------------------------------------------------------
; Proyecto C64 - Plantilla ACME 0.97 (Zem)
; Punto de entrada compilable a PRG con cabecera BASIC auto-run
; ------------------------------------------------------------

* = $0801

; 10 SYS 2061
!byte $0b, $08, $0a, $00, $9e, $32, $30, $36, $31, $00, $00, $00

* = $080d

!src "src/core/constantes.asm"
!src "src/core/zeropage.asm"
!src "src/gfx/pantalla.asm"
!src "src/input/joystick.asm"
!src "src/sound/sid_player.asm"

inicio:
    sei
    jsr setup_sistema
    jsr pantalla_init
    jsr music_init

bucle_principal:
    jsr joystick_leer
    jsr actualizar_estado
    jsr render_frame
    jsr music_play
    jmp bucle_principal

setup_sistema:
    lda #$00
    sta $d020
    lda #$06
    sta $d021
    rts

actualizar_estado:
    ; Aquí iría la lógica del juego/programa
    rts

render_frame:
    ; Aquí iría el render por frame
    rts
