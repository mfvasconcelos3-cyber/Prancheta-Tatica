@echo off
rem Copia a Prancheta Tatica para uma pasta fixa, cria o atalho na area de trabalho e abre.
set "DEST=%LOCALAPPDATA%\PranchetaTatica"
if not exist "%DEST%" mkdir "%DEST%"
for %%F in (index.html manifest.webmanifest icon-192.png icon-512.png icon.ico abrir-prancheta.bat) do copy /y "%~dp0%%F" "%DEST%\" >nul
powershell -NoProfile -Command "$s=(New-Object -COM WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\Prancheta Tatica.lnk');$s.TargetPath='%DEST%\abrir-prancheta.bat';$s.WorkingDirectory='%DEST%';$s.IconLocation='%DEST%\icon.ico';$s.WindowStyle=7;$s.Save()" >nul 2>nul
call "%DEST%\abrir-prancheta.bat"
