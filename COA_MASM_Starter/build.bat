
@echo off
setlocal

set "MASM=C:\masm32"
set "IRVINE=C:\COA\Irvine"

echo ==============================
echo Building COA Project
echo ==============================

"%MASM%\bin\ml.exe" /c /coff /Zi /I"%IRVINE%" Main.asm

if errorlevel 1 goto error

"%MASM%\bin\link.exe" /SUBSYSTEM:CONSOLE Main.obj Irvine32.lib kernel32.lib user32.lib /LIBPATH:"%IRVINE%" /LIBPATH:"%MASM%\lib" /OUT:Main.exe

if errorlevel 1 goto error

echo.
echo BUILD SUCCESSFUL!
echo Running program...
echo.

Main.exe
goto end

:error
echo.
echo BUILD FAILED!

:end
echo.
pause
endlocal
