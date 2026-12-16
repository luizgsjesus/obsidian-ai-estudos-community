@echo off
setlocal
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0scripts\instalar.ps1"
if errorlevel 1 echo Consulte docs\Manual.md. Se o Windows bloquear scripts baixados, use o procedimento manual.
pause
