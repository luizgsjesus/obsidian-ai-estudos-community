@echo off
setlocal
if not exist "%~dp0estudos-pessoais\.obsidian\" (
  echo Execute INSTALAR-WINDOWS.cmd primeiro.
  pause
  exit /b 1
)
echo Na primeira abertura, escolha Abrir pasta como cofre:
echo %~dp0estudos-pessoais
start "" "obsidian://open"
pause
