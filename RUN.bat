@echo off
setlocal
cd /d "%~dp0"
title ImageToClipboardOCR Setup

echo ==========================================
echo       ImageToClipboardOCR
echo ==========================================
echo.

where py >nul 2>nul
if errorlevel 1 goto NO_PY_LAUNCHER

set "PYTHON_CMD=py -3.12"
%PYTHON_CMD% --version >nul 2>nul
if not errorlevel 1 goto CHECK_PYTHON

set "PYTHON_CMD=py -3.11"
%PYTHON_CMD% --version >nul 2>nul
if not errorlevel 1 goto CHECK_PYTHON

echo.
echo Compatible Python was not found.
echo This app requires Python 3.11 or 3.12.
echo Python 3.15 is not supported by the current RapidOCR dependency.
echo Install Python 3.12 from https://www.python.org/downloads/
echo Make sure the Python Launcher is installed, then run this file again.
pause
exit /b 1

:NO_PY_LAUNCHER
echo Python Launcher (py) was not found.
echo Install Python 3.12 from https://www.python.org/downloads/
echo Make sure to include the Python Launcher, then run this file again.
pause
exit /b 1

:CHECK_PYTHON
%PYTHON_CMD% --version
if errorlevel 1 (
    echo Could not start the selected Python version.
    pause
    exit /b 1
)

echo.
echo Checking pip...
%PYTHON_CMD% -m pip --version
if errorlevel 1 (
    %PYTHON_CMD% -m ensurepip --upgrade
    if errorlevel 1 (
        echo Could not prepare pip.
        pause
        exit /b 1
    )
)

echo.
echo Installing or updating requirements...
%PYTHON_CMD% -m pip install --upgrade -r requirements.txt
if errorlevel 1 (
    echo.
    echo Dependency installation failed. Check your internet connection and try again.
    pause
    exit /b 1
)

echo.
echo Starting ImageToClipboardOCR...
echo The console will remain open so startup errors are visible.
echo Close the OCR app normally when finished.
echo.
%PYTHON_CMD% "%~dp0image_to_clipboard_ocr.py"
set "APP_EXIT_CODE=%ERRORLEVEL%"

echo.
if not "%APP_EXIT_CODE%"=="0" (
    echo ImageToClipboardOCR closed with error code %APP_EXIT_CODE%.
) else (
    echo ImageToClipboardOCR has closed.
)
echo.
pause
exit /b %APP_EXIT_CODE%
