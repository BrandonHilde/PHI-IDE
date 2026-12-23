@echo off
rem Builds PHI-IDE on Windows (see build.phi): build [run^|test]
cd /d "%~dp0"
if "%PHI_EXE%"=="" (phi run build.phi --target windows64 -- %*) else ("%PHI_EXE%" run build.phi --target windows64 -- %*)
