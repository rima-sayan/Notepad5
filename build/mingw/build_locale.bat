@ECHO OFF
@rem Build the localized resource-only DLLs (locale\<lang>\Notepad5.dll, matepath.dll)
@rem with MinGW, the counterpart of locale\Locale.sln for MSVC.
@rem usage: build_locale.bat [Release|Debug] [x64|Win32]   (default Release x64)

SETLOCAL ENABLEEXTENSIONS
CD /D %~dp0

SET "CONFIG=Release"
IF NOT "%~1" == "" SET "CONFIG=%~1"
SET "ARCH=x64"
IF NOT "%~2" == "" SET "ARCH=%~2"
SET "BIN=..\bin\%CONFIG%_%ARCH%"
SET "OBJ=%BIN%\obj\locale"
SET "LOCALE_SRC=..\..\locale"

IF NOT EXIST "%OBJ%" MD "%OBJ%"

FOR /D %%L IN ("%LOCALE_SRC%\*") DO CALL :SubLang "%%~nxL"
GOTO :END

:SubLang
SET "LANG=%~1"
IF NOT EXIST "%LOCALE_SRC%\%LANG%\Notepad4.rc" EXIT /B 0
IF NOT EXIST "%BIN%\locale\%LANG%" MD "%BIN%\locale\%LANG%"
CALL :SubBuild Notepad5 Notepad4
CALL :SubBuild matepath
EXIT /B 0

:SubBuild
SET "PROJ=%~1"
SET "RCSRC=%~2"
IF "%RCSRC%" == "" SET "RCSRC=%~1"
windres -c 65001 -DUNICODE -D_UNICODE -DRC_INVOKED -I "%LOCALE_SRC%\%LANG%" "%LOCALE_SRC%\%LANG%\%RCSRC%.rc" -O coff -o "%OBJ%\%PROJ%_%LANG%.res"
IF ERRORLEVEL 1 (ECHO [ERROR] %LANG%\%RCSRC%.rc & EXIT /B 1)
g++ -shared -nostdlib -Wl,--no-insert-timestamp -o "%BIN%\locale\%LANG%\%PROJ%.dll" "%OBJ%\%PROJ%_%LANG%.res" 2>NUL
IF ERRORLEVEL 1 (ECHO [ERROR] %LANG%\%PROJ%.dll & EXIT /B 1)
ECHO [OK] %LANG%\%PROJ%.dll
EXIT /B 0

:END
ECHO Done: %BIN%\locale
ENDLOCAL
