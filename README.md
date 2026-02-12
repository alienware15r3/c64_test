# Proyecto C64 – ACME (Zem) + SID + VICE

Plantilla modular para desarrollo de programas/videojuegos en Commodore 64 con ACME 0.97.

## Estructura

- `src/programa.asm`: entrada principal + bucle principal.
- `src/core/`: constantes y estado global.
- `src/gfx/`: inicialización/render de pantalla.
- `src/input/`: lectura de joystick.
- `src/sound/`: reproducción SID (`sid_player.asm` + `music_data.asm`).
- `tools/convert_sid.py`: convierte `.sid` (PSID/RSID) en include ACME.

## Compilar

### Opción directa

```bash
acme -f cbm -l build/labels.txt -o build/programa.prg src/programa.asm
```

### Opción con Makefile

```bash
make build
```

Si ACME no está en `PATH`, puedes indicar la ruta manualmente:

```bash
make build ACME=/ruta/a/acme
```

Para el caso indicado en este proyecto (ACME en `d:\src\c64\bin\acme\acme.exe`),
en WSL normalmente corresponde a:

```bash
make build ACME=/mnt/d/src/c64/bin/acme/acme.exe
```

O en Windows (CMD):

```bat
build_windows.bat
```

Genera un `.prg` con cabecera BASIC auto-ejecutable (`SYS 2061`).

## Ejecutar en VICE

```bash
x64sc build/programa.prg
```

## Incluir música SID

1. Copia tu música a `assets/tema.sid`.
2. Genera `music_data.asm`:

```bash
python3 tools/convert_sid.py assets/tema.sid src/sound/music_data.asm
```

3. Recompila con ACME.

## Notas de integración

- El reproductor llama en cada frame a `MUSIC_PLAY`.
- `music_init` usa subtune `0`.
- Si no conviertes un SID todavía, el stub por defecto evita cuelgues (no reproduce música real).

## Solución rápida al error de ACME

Si ves un error tipo *"No se encontró ACME"*, no es un fallo del código ASM: significa que el binario `acme` no es visible desde el entorno actual.

- Si estás en Windows CMD: `build_windows.bat`
- Si estás en WSL con ACME en `d:\src\c64\bin\acme\acme.exe`:

```bash
make build ACME=/mnt/d/src/c64/bin/acme/acme.exe
```

- Si estás en otro Linux/contenedor, instala ACME o pasa su ruta con `ACME=...`.

## Publicar cambios en GitHub

Si en GitHub ves el repositorio vacío, normalmente el problema no es la compilación: faltó hacer `push` al remoto.

1. Verifica la rama y commits locales:

```bash
git status
git log --oneline -5
```

2. Comprueba que exista remoto `origin`:

```bash
git remote -v
```

3. Si no hay remoto, configúralo:

```bash
git remote add origin https://github.com/alienware15r3/c64_test.git
```

4. Sube la rama actual (`work` en este entorno) a `main` en GitHub:

```bash
git push -u origin work:main
```

Si prefieres mantener ramas, crea un PR en GitHub en vez de empujar directo a `main`.


### Cómo obtener en tu PC los archivos que están en este entorno

Si tú no tienes estos archivos en local, puedes llevártelos con un **bundle Git** (incluye commits y ramas).

1. En este entorno (donde sí está el proyecto), crear bundle:

```bash
git bundle create c64_test.bundle --all
```

2. Descarga `c64_test.bundle` a tu PC desde la plataforma del contenedor.

3. En tu PC, reconstruye el repo desde el bundle:

```bash
git clone c64_test.bundle c64_test
cd c64_test
git branch -a
```

4. Conecta con GitHub y publica:

```bash
git remote add origin https://github.com/alienware15r3/c64_test.git
git push -u origin work:main
```

Alternativa sin clonar: también puedes generar un parche (`git format-patch`) y aplicarlo en tu repo local con `git am`, pero `bundle` suele ser más simple para “copiar” todo el historial.


## Descarga rápida con botón local

Si quieres un botón de descarga, abre `download_bundle.html` en un navegador y pulsa **Descargar c64_test.bundle**.

Antes de eso, crea/actualiza el bundle:

```bash
git bundle create c64_test.bundle --all
```

### Si `git clone` baja un repo “vacío”

Esto pasa cuando **GitHub no tiene commits en ninguna rama publicada** (o no tiene `main` publicada todavía).

Compruébalo así desde tu máquina:

```bash
git ls-remote --heads https://github.com/alienware15r3/c64_test.git
```

- Si no sale ninguna línea, el remoto está vacío.
- Si sale una rama distinta de `main`, clona y cámbiate a esa rama.

Para publicar el histórico local por primera vez y dejar `main` visible en GitHub:

```bash
git push -u origin work:main
```

Luego verifica en la web que existe la rama `main` y (opcional) márcala como rama por defecto en **Settings → Branches**.
