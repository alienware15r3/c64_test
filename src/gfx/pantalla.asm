pantalla_init:
    lda #147          ; CHR$(147) limpia pantalla
    jsr $ffd2
    rts
