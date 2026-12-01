@echo off
REM ============================================================================
REM  Power Station Wars - join the host's game as player 2 or 3
REM
REM      join.bat Bob                     find the host on the network
REM      join.bat Bob 192.168.0.106       ... or name the host's address
REM                                       (school / guest Wi-Fi often blocks finding it)
REM
REM  Needs Python 3 (python.org, with tkinter) and pyserial:
REM      python -m pip install -r requirements.txt       (once)
REM  or uv (then nothing else to install).
REM ============================================================================
setlocal
set "NAME=%~1"
if "%NAME%"=="" set "NAME=Player"
set "WHERE=--join"
if not "%~2"=="" set "WHERE=--join %~2"
pushd "%~dp0"
where uv >nul 2>nul
if errorlevel 1 (
    python tools\station\station.py %WHERE% --name %NAME%
) else (
    uv run tools\station\station.py %WHERE% --name %NAME%
)
popd
