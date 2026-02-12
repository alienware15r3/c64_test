; Stub por defecto: reemplazar con salida de tools/convert_sid.py

MUSIC_LOAD_ADDR = $1000
MUSIC_INIT = $1000
MUSIC_PLAY = $1003

* = MUSIC_LOAD_ADDR
!byte $60, $60, $60, $60 ; RTS padding para evitar cuelgues sin SID real
