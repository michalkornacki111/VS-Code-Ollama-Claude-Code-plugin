@echo off
setlocal

set "SCRIPT_DIR=%~dp0"
set "VSIX=%SCRIPT_DIR%ollama-claude-launcher-3.1.2.vsix"

if not exist "%VSIX%" (
  echo Error: Could not find "%VSIX%"
  pause
  exit /b 1
)

where code >nul 2>&1
if errorlevel 1 (
  echo Error: VS Code CLI ^('code'^) was not found on PATH.
  echo You can install manually in VS Code:
  echo   Extensions ^(Ctrl+Shift+X^) -^> ... -^> Install from VSIX...
  echo   Select: "%VSIX%"
  pause
  exit /b 1
)

echo Installing Ollama Claude Launcher into VS Code...
call code --install-extension "%VSIX%" --force
if errorlevel 1 (
  echo Installation failed.
  pause
  exit /b 1
)

echo.
echo Done! Reload VS Code ^(Ctrl+Shift+P -^> Developer: Reload Window^).
pause
