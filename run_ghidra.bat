@echo off
setlocal

rem Project root (directory containing this batch file)
set "PROJECT_DIR=%~dp0"
if "%PROJECT_DIR:~-1%"=="\" set "PROJECT_DIR=%PROJECT_DIR:~0,-1%"

rem Ghidra installation - set GHIDRA_HOME to override this default
if "%GHIDRA_HOME%"=="" set "GHIDRA_HOME=C:\Users\PDBD232\Documents\opencod\Ferramentas\ghidra_12.2_PUBLIC_20261016\ghidra_12.2_PUBLIC"

set "GH=%GHIDRA_HOME%\support\analyzeHeadless.bat"
set "PROJ=%PROJECT_DIR%\ghidra_proj"
set "SCRIPTDIR=%PROJECT_DIR%"

if "%~1"=="" (
    echo Uso: run_ghidra.bat "caminho\para\SLUS_212.77"
    exit /b 1
)
set "ELF=%~1"

call "%GH%" "%PROJ%" Barnyard -import "%ELF%" -postScript ExportPS2FunctionsHeadless.java "%PROJECT_DIR%" -scriptPath "%SCRIPTDIR%" -overwrite

endlocal
