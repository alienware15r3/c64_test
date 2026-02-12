; ------------------------------------------------------------
; Reproductor SID genérico
; - Usa etiquetas definidas en src/sound/music_data.asm
; ------------------------------------------------------------

!src "src/sound/music_data.asm"

music_init:
    lda #$00          ; subtune 0
    jsr MUSIC_INIT
    rts

music_play:
    jsr MUSIC_PLAY
    rts
