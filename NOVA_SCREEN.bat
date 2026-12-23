
@echo off
setlocal

set "URL=https://tubular-sunburst-f0a988.netlify.app/"
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"

if not exist "%EDGE%" set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"

if exist "%EDGE%" (
    start "" "%EDGE%" --app="%URL%" --window-size=900,600 --window-position=100,100
    exit /b
)

set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"

if exist "%CHROME%" (
    start "" "%CHROME%" --app="%URL%" --window-size=900,600 --window-position=100,100
    exit /b
)

start "" "%URL%"
endlocal

