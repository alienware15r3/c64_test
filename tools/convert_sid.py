#!/usr/bin/env python3
"""Convierte un fichero PSID/RSID a include ACME.

Uso:
    python3 tools/convert_sid.py assets/tema.sid src/sound/music_data.asm
"""

from __future__ import annotations

import pathlib
import struct
import sys

HEADER_SIZE = 0x7C


def be16(data: bytes, offset: int) -> int:
    return struct.unpack_from('>H', data, offset)[0]


def main() -> int:
    if len(sys.argv) != 3:
        print('Uso: python3 tools/convert_sid.py <input.sid> <output.asm>')
        return 1

    sid_path = pathlib.Path(sys.argv[1])
    asm_path = pathlib.Path(sys.argv[2])

    raw = sid_path.read_bytes()
    if len(raw) < HEADER_SIZE:
        raise ValueError('SID demasiado pequeño')

    magic = raw[0:4]
    if magic not in (b'PSID', b'RSID'):
        raise ValueError('Formato no soportado (se esperaba PSID/RSID)')

    data_offset = be16(raw, 0x06)
    load_addr = be16(raw, 0x08)
    init_addr = be16(raw, 0x0A)
    play_addr = be16(raw, 0x0C)

    # Si load_addr == 0, los 2 primeros bytes de datos contienen dirección de carga
    payload = raw[data_offset:]
    skip_bytes = data_offset
    if load_addr == 0:
        if len(payload) < 2:
            raise ValueError('SID sin datos suficientes para dirección de carga')
        load_addr = struct.unpack_from('<H', payload, 0)[0]
        skip_bytes = data_offset + 2

    asm_path.parent.mkdir(parents=True, exist_ok=True)
    sid_rel = sid_path.as_posix()

    asm = f"""; Generado automáticamente por tools/convert_sid.py
MUSIC_LOAD_ADDR = ${load_addr:04x}
MUSIC_INIT = ${init_addr:04x}
MUSIC_PLAY = ${play_addr:04x}

* = MUSIC_LOAD_ADDR
!bin \"{sid_rel}\", ${skip_bytes:x}
"""
    asm_path.write_text(asm, encoding='utf-8')

    print(f'OK: {sid_path} -> {asm_path}')
    print(f'LOAD=${load_addr:04X} INIT=${init_addr:04X} PLAY=${play_addr:04X}')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
