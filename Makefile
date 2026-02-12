# ------------------------------------------------------------
# Build C64 con ACME
#
# Uso típico:
#   make build
#
# Si ACME no está en PATH:
#   make build ACME=/ruta/a/acme
#
# Para el caso Windows indicado por el usuario:
#   d:\src\c64\bin\acme\acme.exe
# En WSL normalmente corresponde a:
#   /mnt/d/src/c64/bin/acme/acme.exe
# ------------------------------------------------------------

ACME ?= acme
WIN_ACME := /mnt/d/src/c64/bin/acme/acme.exe

SRC := src/programa.asm
OUT := build/programa.prg
LBL := build/labels.txt

.PHONY: all build run clean check-acme

all: build

# Si ACME sigue siendo "acme" e incluso existe el mapeo de Windows en WSL,
# lo usamos automáticamente.
ifeq ($(ACME),acme)
ifneq (,$(wildcard $(WIN_ACME)))
ACME := $(WIN_ACME)
endif
endif

check-acme:
	@command -v "$(ACME)" >/dev/null 2>&1 || test -x "$(ACME)" || { \
		echo "[ERROR] No se encontró ACME."; \
		echo ""; \
		echo "Intentado: $(ACME)"; \
		echo ""; \
		echo "Soluciones:"; \
		echo "  1) Instalar ACME en PATH y ejecutar: make build"; \
		echo "  2) Indicar ruta manual: make build ACME=/ruta/a/acme"; \
		echo "  3) Si tu ACME está en d:/src/c64/bin/acme/acme.exe,"; \
		echo "     en WSL usa: make build ACME=$(WIN_ACME)"; \
		echo "  4) En Windows CMD usa: build_windows.bat"; \
		exit 127; \
	}

build: check-acme
	mkdir -p build
	$(ACME) -f cbm -l $(LBL) -o $(OUT) $(SRC)

run: build
	x64sc $(OUT)

clean:
	rm -f $(OUT) $(LBL)
