@echo off
echo ============================================
echo  NUC980 NuWriter Installation Script
echo ============================================
echo.

echo [1/2] Cloning PyNuWriter from GitHub...
if exist "PyNuWriter\.git" (
    git.exe -C PyNuWriter pull
) else (
    git.exe clone https://github.com/wosayttn/PyNuWriter
)
IF %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to clone/update PyNuWriter repository
    pause
    exit /b 1
)

echo [2/2] Installing Python dependencies...
pip3 install -r PyNuWriter\requirements.txt
IF %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to install Python packages
    pause
    exit /b 1
)

echo.
echo ============================================
echo  NuWriter installation completed!
echo  Run nuwriter_program_spinand.bat or nuwriter_program_sd.bat to flash.
echo ============================================
pause
