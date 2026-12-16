@echo off
setlocal
if not exist "%~dp0estudos-pessoais\.obsidian\" (
  echo Execute INSTALAR-WINDOWS.cmd primeiro.
  pause
  exit /b 1
)
cd /d "%~dp0estudos-pessoais" || exit /b 1
where claude >nul 2>&1
if errorlevel 1 (
  echo Claude Code nao encontrado. Reabra a sessao do Windows ou consulte docs\Manual.md.
  pause
  exit /b 1
)
call claude --permission-mode default
pause
