@echo off
REM ============================================================
REM  SmartEmoteWheel - Sync vom Entwicklungsordner ins Spiel
REM  EINMALIG ANPASSEN: Pfad zu deinem _forever_\Interface\AddOns
REM ============================================================
set "ZIEL=C:\PFAD\ZU\_forever_\Interface\AddOns\SmartEmoteWheel"

set "QUELLE=%~dp0"
if "%QUELLE:~-1%"=="\" set "QUELLE=%QUELLE:~0,-1%"

if not exist "%ZIEL%\.." (
    echo [FEHLER] AddOns-Ordner nicht gefunden: %ZIEL%\..
    echo Bitte den Pfad oben in sync.bat eintragen.
    pause
    exit /b 1
)

REM Spiegelt Lua/TOC/TGA, laesst Entwuerfe (jpeg/png) und dieses Skript weg
robocopy "%QUELLE%" "%ZIEL%" /MIR /XF *.jpeg *.jpg *.png *.bat *.md *.zip LICENSE .gitignore /XD .git release screenshots /NFL /NDL /NJH /NP

if %ERRORLEVEL% GEQ 8 (
    echo [FEHLER] Kopieren fehlgeschlagen.
) else (
    echo [OK] SmartEmoteWheel synchronisiert. Im Spiel: /reload
)
pause
