@echo off
setlocal
cd /d "%~dp0"

echo ==========================================
echo  Side Meters Suite - gerar executaveis
echo ==========================================
echo.

where py >nul 2>&1
if errorlevel 1 (
    echo [ERRO] O comando "py" nao foi encontrado.
    echo Instale o Python e marque "Add python.exe to PATH".
    goto :fim
)

py -m PyInstaller --version >nul 2>&1
if errorlevel 1 (
    echo PyInstaller nao encontrado. Instalando...
    py -m pip install pyinstaller
    if errorlevel 1 (
        echo [ERRO] Nao foi possivel instalar o PyInstaller.
        goto :fim
    )
)

call :build SideMeterDevices
if errorlevel 1 goto :fim

call :build SideMetersSuiteUI
if errorlevel 1 goto :fim

if exist build rmdir /s /q build
if exist dist rmdir /s /q dist
if exist SideMeterDevices.spec del /q SideMeterDevices.spec
if exist SideMetersSuiteUI.spec del /q SideMetersSuiteUI.spec

echo.
echo ==========================================
echo  Pronto! Executaveis gerados nesta pasta:
echo    SideMeterDevices.exe
echo    SideMetersSuiteUI.exe
echo ==========================================
goto :fim


:build
echo.
echo --- Gerando %~1.exe ---

if not exist "%~1.py" (
    echo [ERRO] Arquivo "%~1.py" nao encontrado nesta pasta.
    exit /b 1
)

set "ICONE="
if exist "%~1.ico" (
    set "ICONE=--icon=%~1.ico"
) else (
    echo Aviso: "%~1.ico" nao encontrado, gerando sem icone.
)

py -m PyInstaller --onefile --noconsole --clean %ICONE% "%~1.py"
if errorlevel 1 (
    echo [ERRO] Falha ao gerar %~1.exe.
    exit /b 1
)

copy /y "dist\%~1.exe" "%~dp0%~1.exe" >nul
if errorlevel 1 (
    echo [ERRO] Nao consegui copiar %~1.exe. Feche o programa se ele estiver aberto.
    exit /b 1
)

exit /b 0


:fim
echo.
pause
endlocal
