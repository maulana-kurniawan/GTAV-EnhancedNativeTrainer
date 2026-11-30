@echo off
setlocal EnableExtensions

title Enhanced Native Trainer - One-Click Build

pushd "%~dp0"

set "CONFIG=Release"
set "PLATFORM=x64"
set "TARGET=Build"
set "NO_PAUSE=0"

:parse_args
if "%~1"=="" goto args_done
if /I "%~1"=="Release" set "CONFIG=Release"
if /I "%~1"=="Debug" set "CONFIG=Debug"
if /I "%~1"=="rebuild" set "TARGET=Rebuild"
if /I "%~1"=="clean" set "TARGET=Clean"
if /I "%~1"=="--no-pause" set "NO_PAUSE=1"
shift
goto parse_args
:args_done

echo ========================================================
echo  Enhanced Native Trainer - Build Script
echo  Configuration : %CONFIG% ^| Platform : %PLATFORM% ^| Target : %TARGET%
echo ========================================================
echo.

set "MSBUILD="
set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
if not exist "%VSWHERE%" set "VSWHERE=%ProgramFiles%\Microsoft Visual Studio\Installer\vswhere.exe"

if exist "%VSWHERE%" (
    for /f "usebackq delims=" %%i in (`"%VSWHERE%" -latest -prerelease -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -find MSBuild\**\Bin\MSBuild.exe`) do (
        if not defined MSBUILD set "MSBUILD=%%i"
    )
)

if not defined MSBUILD if exist "%VSWHERE%" (
    for /f "usebackq delims=" %%i in (`"%VSWHERE%" -latest -prerelease -products * -requires Microsoft.Component.MSBuild -find MSBuild\**\Bin\MSBuild.exe`) do (
        if not defined MSBUILD set "MSBUILD=%%i"
    )
)

if not defined MSBUILD (
    for /f "delims=" %%i in ('where msbuild.exe 2^>nul') do (
        if not defined MSBUILD set "MSBUILD=%%i"
    )
)

if not defined MSBUILD (
    echo [ERROR] MSBuild.exe tidak ditemukan!
    echo Pastikan Visual Studio atau Visual Studio Build Tools ^(Desktop development with C++^) sudah terpasang.
    set "BUILD_ERR=1"
    goto done
)

echo [INFO] Menggunakan MSBuild:
echo        "%MSBUILD%"
echo.

"%MSBUILD%" "EnhancedNativeTrainer.sln" /t:%TARGET% /m /nologo /v:minimal /p:Configuration=%CONFIG% /p:Platform=%PLATFORM%
set "BUILD_ERR=%ERRORLEVEL%"

echo.
if not "%BUILD_ERR%"=="0" (
    echo ========================================================
    echo  [FAILED] Build gagal dengan exit code %BUILD_ERR%.
    echo ========================================================
    goto done
)

set "OUT_ASI=%~dp0EnhancedNativeTrainer\bin\%CONFIG%\EnhancedNativeTrainer.asi"
if /I "%TARGET%"=="Clean" (
    echo ========================================================
    echo  [SUCCESS] Clean %CONFIG% selesai.
    echo ========================================================
    goto done
)

if exist "%OUT_ASI%" (
    for %%F in ("%OUT_ASI%") do (
        echo ========================================================
        echo  [SUCCESS] Build selesai!
        echo  Output : %%~fF
        echo  Size   : %%~zF bytes
        echo  Time   : %%~tF
        echo ========================================================
    )
) else (
    echo ========================================================
    echo  [WARNING] MSBuild selesai tanpa error, tapi file .asi tidak ditemukan di:
    echo  %OUT_ASI%
    echo ========================================================
    set "BUILD_ERR=1"
)

:done
popd
if "%NO_PAUSE%"=="0" (
    echo.
    pause
)
exit /b %BUILD_ERR%
