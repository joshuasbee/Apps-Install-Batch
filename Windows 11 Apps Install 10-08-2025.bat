@echo Installing Basic Application Loadout
@echo Script generated 25JAN2014 by Adam Page
@echo Last Updated 08Oct2025 by Joshua Bee

NET USE * /d /y REM clears out any existing network maps for the script

CLS

@ECHO OFF
ECHO.
ECHO Florida Department of Health - Imaging
ECHO.
ECHO (1) Alachua
ECHO (2) Bradford
ECHO (3) Columbia
ECHO (4) Dixie
ECHO (5) Gilchrist
ECHO (6) Hamilton
ECHO (7) Lafayette
ECHO (8) Levy
ECHO (9) Suwannee
ECHO (10) Union
ECHO.

SET CHD=
SET /p CHD="Installing from which county? "
@ECHO OFF
IF "%CHD%"=="" GOTO BadChoice

setlocal
    :: Get the OS build number from the registry
    for /f "tokens=3" %%a in ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v CurrentBuildNumber') do set build=%%a

    if "%build%"=="22631" (
        echo Detected Windows 11, 23H2
        SET "LWIN=23"
    ) else if "%build%"=="26100" (
        echo Detected Windows 11, 24H2
        SET "LWIN=24"
    ) else (
        echo Neither Windows 11 23H2 nor 24H2 detected.
        SET "LWIN=1"
    )

    :: Check the actual state of .NET Framework 3.5
    for /f "tokens=2 delims=: " %%A in ('dism /online /Get-FeatureInfo /FeatureName:NetFx3 ^| findstr /i "State"') do (
        set "netfx3state=%%A"
    )

    REM Trim any trailing spaces
    set "netfx3state=%netfx3state: =%"

    if /i "%netfx3state%"=="Enabled" (
        echo .NET Framework 3.5 is enabled.
        SET "LWIN=1"
    ) else (
        echo .NET Framework 3.5 is %netfx3state%
    )

endlocal & SET "WIN=%LWIN%"

SET Server=
    IF %CHD%==1 GOTO Alachua
    IF %CHD%==2 GOTO Bradford
    IF %CHD%==3 GOTO Columbia
    IF %CHD%==4 GOTO Dixie
    IF %CHD%==5 GOTO Gilchrist
    IF %CHD%==6 GOTO Hamilton
    IF %CHD%==7 GOTO Lafayette
    IF %CHD%==8 GOTO Levy
    IF %CHD%==9 GOTO Suwannee
    IF %CHD%==10 GOTO Union
    GOTO BadChoice

    :Alachua
    NET USE S: \\<FILE_SERVER>\StandardApps$
    GOTO NetInstall

    :SW Clinic
    NET USE S: \\<FILE_SERVER>\StandardApps$
    GOTO NetInstall

    :Bradford
    NET USE S: \\<FILE_SERVER>\D$\StandardApps$
    GOTO NetInstall

    :Columbia
    NET USE S: \\<FILE_SERVER>\StandardApps$
    GOTO NetInstall

    :Dixie
    NET USE S: \\<FILE_SERVER>\StandardApps$
    GOTO NetInstall

    :Gilchrist
    NET USE S: \\<FILE_SERVER>\StandardApps$
    GOTO NetInstall

    :Hamilton
    NET USE S: \\<FILE_SERVER>\StandardApps$
    GOTO NetInstall

    :Lafayette
    NET USE S: \\<FILE_SERVER>\StandardApps$
    GOTO NetInstall

    :Levy
    NET USE S: \\<FILE_SERVER>\StandardApps$
    GOTO NetInstall

    :Suwannee
    NET USE S: \\<FILE_SERVER>\StandardApps$
    GOTO NetInstall

    :Union
    NET USE S: \\<FILE_SERVER>\StandardApps$
    GOTO NetInstall

:NetInstall

@REM Install .net 3.5 based on current windows version
IF "%WIN%"=="23" GOTO 23H2
IF "%WIN%"=="24" GOTO 24H2
IF "%WIN%"=="1" GOTO Install REM Skip install if .NET 3.5 is already enabled
IF "%WIN%"=="" GOTO BadChoice
GOTO BadChoice

:23H2
echo|set /p=Installing .NET 3.5 for 23H2
DISM /Online /Enable-Feature /FeatureName:NetFx3 /All /Source:S:\sxs23 /LimitAccess /Quiet
<nul set /p=...Done!
echo.
GOTO Install

:24H2
echo|set /p=Installing .NET 3.5 for 24H2
DISM /Online /Enable-Feature /FeatureName:NetFx3 /All /Source:S:\sxs24 /LimitAccess /Quiet
<nul set /p=...Done!
echo.
GOTO Install

:Install
@echo OFF
ver | find "10.0" > NUL
IF errorlevel = 1 GOTO :NOT8X64
IF errorlevel = 0 GOTO :64_BIT

:64_BIT
IF %processor_architecture%==AMD64 (
    GOTO :1
)    ELSE (
    GOTO :NOT8X64
)

:1
@echo off
echo|set /p=Installing Java
S:\Java\JavaSetup8u381.exe INSTALL_SILENT=Enable STATIC=1 WEB_JAVA=1 WEB_JAVA_SECURITY_LEVEL=L
reg add "hklm\software\javasoft\java update\policy" /f /v "EnableJavaUpdate" /t REG_DWORD /d "0">nul
reg add "hklm\software\wow6432node\javasoft\java update\policy" /f /v "EnableJavaUpdate" /t REG_DWORD /d "0">nul
<nul set /p=...Done!
echo.
GOTO :2

:2
@echo off
echo|set /p=Installing HP Universal Print Drivers
"S:\HPupd\upd-pcl6-x64-7.4.0.25959\Install.exe" /q /h /infstage
<nul set /p=...Done!
echo.
GOTO :3

:3
@echo off
echo|set /p=Installing AutoHotKeys
"S:\AutoHotKey\AutoHotkey104805_Install.exe" /S
<nul set /p=...Done!
echo.
GOTO :4

:4
@echo off
echo|set /p=Installing Dymo LabelWriter Drivers
msiexec /i "S:\Dymo\dymo x64 drivers.msi" /qn /norestart
<nul set /p=...Done!
echo.
GOTO :5

:5
@echo off
echo|set /p=Installing Zebra Printer Drivers
"S:\Zebra\zsu-1191325\zsu-1191325.exe" /S
<nul set /p=...Done!
echo.
GOTO :6

:6
@echo off
echo|set /p=Installing Fujitsu ScanSnap Drivers
REM Create temp folder
SETLOCAL
SET TEMPINSTALL=C:\Temp\ScanSnapInstall
IF NOT EXIST "%TEMPINSTALL%" MKDIR "%TEMPINSTALL%"

REM Copy installer and ISS file locally
COPY "S:\ScanSnap\WinManagerV72L70WW.exe" "%TEMPINSTALL%" >nul
COPY "S:\ScanSnap\setup.iss" "%TEMPINSTALL%" >nul

"%TEMPINSTALL%\WinManagerV72L70WW.exe" /s /f1"%TEMPINSTALL%\setup.iss" /f2"C:\Temp\ScanSnapInstall.txt"

IF EXIST "C:\Program Files (x86)\PFU\ScanSnap\Driver\SsWifiTool" RMDIR /S /Q "C:\Program Files (x86)\PFU\ScanSnap\Driver\SsWifiTool">nul
IF EXIST "C:\Program Files (x86)\PFU\ScanSnap\Driver\SsWizard" RMDIR /S /Q "C:\Program Files (x86)\PFU\ScanSnap\Driver\SsWizard">nul
IF EXIST "C:\Temp" RMDIR /S /Q "C:\Temp">nul
<nul set /p=...Done!
echo.
GOTO :7

:7
@echo off
echo|set /p=Creating Desktop Shortcuts
xcopy /q /y /i /e "S:\shortcuts\*.*" "C:\Users\Public\Desktop\" >nul
<nul set /p=...Done!
echo.
GOTO :8

:8
@echo off
@echo.
@echo Updating Security Policies - this computer will restart when complete.
If Exist C:\MININT\nul rd C:\MININT /s /q >nul
If Exist C:\_SMSTaskSequence\nul rd C:\_SMSTaskSequence /s /q >nul
c:
cd /
echo n | gpupdate /target:user /force >nul
echo n | gpupdate /target:computer /force >nul
shutdown /r
GOTO :END

:NOT8X64
echo This script can only run on Windows 64-bit computers!
pause
GOTO :END

:BadChoice
CLS
ECHO Not a valid choice, cancelling
timeout /t 3 /nobreak > nul

:END
exit
