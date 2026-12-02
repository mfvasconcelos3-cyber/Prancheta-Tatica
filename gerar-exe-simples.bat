@echo off
setlocal
cd /d "%~dp0"
set "SED=%TEMP%\prancheta.sed"
echo Gerando Prancheta-Tatica.exe ...
>"%SED%" echo ; gerado automaticamente
>>"%SED%" echo [Version]
>>"%SED%" echo Class=IEXPRESS
>>"%SED%" echo SEDVersion=3
>>"%SED%" echo [Options]
>>"%SED%" echo PackagePurpose=InstallApp
>>"%SED%" echo ShowInstallProgramWindow=0
>>"%SED%" echo HideExtractAnimation=1
>>"%SED%" echo UseLongFileName=1
>>"%SED%" echo InsideCompressed=0
>>"%SED%" echo CAB_FixedSize=0
>>"%SED%" echo CAB_ResvCodeSigning=0
>>"%SED%" echo RebootMode=N
>>"%SED%" echo InstallPrompt=%%InstallPrompt%%
>>"%SED%" echo DisplayLicense=%%DisplayLicense%%
>>"%SED%" echo FinishMessage=%%FinishMessage%%
>>"%SED%" echo TargetName=%%TargetName%%
>>"%SED%" echo FriendlyName=%%FriendlyName%%
>>"%SED%" echo AppLaunched=%%AppLaunched%%
>>"%SED%" echo PostInstallCmd=%%PostInstallCmd%%
>>"%SED%" echo AdminQuietInstCmd=%%AdminQuietInstCmd%%
>>"%SED%" echo UserQuietInstCmd=%%UserQuietInstCmd%%
>>"%SED%" echo SourceFiles=SourceFiles
>>"%SED%" echo [Strings]
>>"%SED%" echo InstallPrompt=
>>"%SED%" echo DisplayLicense=
>>"%SED%" echo FinishMessage=
>>"%SED%" echo TargetName=%~dp0Prancheta-Tatica.exe
>>"%SED%" echo FriendlyName=Prancheta Tatica
>>"%SED%" echo AppLaunched=cmd /c instalar-e-abrir.bat
>>"%SED%" echo PostInstallCmd=^<None^>
>>"%SED%" echo AdminQuietInstCmd=
>>"%SED%" echo UserQuietInstCmd=
>>"%SED%" echo FILE0="index.html"
>>"%SED%" echo FILE1="manifest.webmanifest"
>>"%SED%" echo FILE2="icon-192.png"
>>"%SED%" echo FILE3="icon-512.png"
>>"%SED%" echo FILE4="icon.ico"
>>"%SED%" echo FILE5="abrir-prancheta.bat"
>>"%SED%" echo FILE6="instalar-e-abrir.bat"
>>"%SED%" echo [SourceFiles]
>>"%SED%" echo SourceFiles0=%~dp0
>>"%SED%" echo [SourceFiles0]
>>"%SED%" echo %%FILE0%%=
>>"%SED%" echo %%FILE1%%=
>>"%SED%" echo %%FILE2%%=
>>"%SED%" echo %%FILE3%%=
>>"%SED%" echo %%FILE4%%=
>>"%SED%" echo %%FILE5%%=
>>"%SED%" echo %%FILE6%%=
if exist "%~dp0Prancheta-Tatica.exe" del "%~dp0Prancheta-Tatica.exe"
iexpress /N /Q "%SED%"
if exist "%~dp0Prancheta-Tatica.exe" (echo.& echo Pronto! O arquivo Prancheta-Tatica.exe foi criado nesta pasta.) else (echo.& echo Nao foi possivel criar o arquivo. Veja o LEIA-ME.)
pause
