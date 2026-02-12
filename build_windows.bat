@echo off
setlocal

set ACME=d:\src\c64\bin\acme\acme.exe
if not "%~1"=="" set ACME=%~1

if not exist "%ACME%" (
  echo [ERROR] No se encontro ACME en: %ACME%
  echo Uso: build_windows.bat [ruta_acme.exe]
  exit /b 1
)

if not exist build mkdir build
"%ACME%" -f cbm -l build\labels.txt -o build\programa.prg src\programa.asm
if errorlevel 1 exit /b %errorlevel%

echo [OK] build\programa.prg generado.
