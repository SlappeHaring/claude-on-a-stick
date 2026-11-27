@echo off
rem Portable Claude Code launcher (Windows). Lives in the root of the stick.
setlocal
set "STICK=%~dp0"
set "STICK=%STICK:~0,-1%"
set "SRC=%STICK%\bin\claude-windows-x64.exe"
if not exist "%SRC%" (
  echo Missing %SRC% - run setup-stick.ps1 first (see README.md).
  exit /b 1
)
set "CLAUDE_CONFIG_DIR=%STICK%\claude-config"
set "DISABLE_AUTOUPDATER=1"
if exist "%STICK%\token.txt" set /p CLAUDE_CODE_OAUTH_TOKEN=<"%STICK%\token.txt"
"%SRC%" %*
endlocal
