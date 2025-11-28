@echo off
REM Activar/crear entorno virtual .venv y ejecutar tests (CMD)
setlocal

REM Comprobar si existe el script de activación
if not exist ".venv\Scripts\activate.bat" (
    echo Entorno virtual no encontrado. Creando .venv...
    python -m venv ".venv" || (
        echo Error: No se pudo crear el entorno virtual. Asegurese de tener Python en PATH.
        pause
        exit /b 1
    )
)

call ".venv\Scripts\activate.bat"

REM Instalar dependencias si existe requirements.txt
if exist "requirements.txt" (
    echo Instalando dependencias desde requirements.txt...
    pip install -r "requirements.txt"
)

echo Ejecutando pruebas unitarias...
python -m unittest discover -v

echo.
echo Presione una tecla para salir...
pause >nul
endlocal