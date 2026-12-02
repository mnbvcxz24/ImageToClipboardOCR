@echo off
setlocal
cd /d "%~dp0"
title ImageToClipboardOCR Setup
color 0B
cls

echo.
echo  ========================================================================
echo                         IMAGE TO CLIPBOARD OCR
echo                         Windows Launcher
echo  ========================================================================
echo.
echo    Select a screen region, recognize text, and copy numbers to clipboard.
echo.
echo  ------------------------------------------------------------------------
echo    STARTUP CHECKLIST
echo  ------------------------------------------------------------------------
echo.

where py >nul 2>nul
if errorlevel 1 goto NO_PY_LAUNCHER

set "PYTHON_CMD=py -3.12"
set "PYTHONW_CMD=pyw -3.12"
%PYTHON_CMD% --version >nul 2>nul
if not errorlevel 1 goto CHECK_PYTHON

set "PYTHON_CMD=py -3.11"
set "PYTHONW_CMD=pyw -3.11"
%PYTHON_CMD% --version >nul 2>nul
if not errorlevel 1 goto CHECK_PYTHON

echo.
echo  [ERROR] Compatible Python was not found.
echo          This app requires Python 3.11 or 3.12.
echo          Python 3.15 is not supported by the current RapidOCR dependency.
echo          Install Python 3.12 from https://www.python.org/downloads/
goto FAILED

:NO_PY_LAUNCHER
echo  [ERROR] Python Launcher (py) was not found.
echo          Install Python 3.12 and include the Python Launcher.
goto FAILED

:CHECK_PYTHON
echo  [1/3] Python version:
%PYTHON_CMD% --version
if errorlevel 1 (
    echo  [ERROR] Could not start the selected Python version.
    goto FAILED
)

echo.
echo  [2/3] Checking pip...
%PYTHON_CMD% -m pip --version
if errorlevel 1 (
    %PYTHON_CMD% -m ensurepip --upgrade
    if errorlevel 1 (
        echo  [ERROR] Could not prepare pip.
        goto FAILED
    )
)

echo.
echo  [3/3] Installing or updating requirements...
%PYTHON_CMD% -m pip install --disable-pip-version-check --upgrade -r requirements.txt
if errorlevel 1 (
    echo  [ERROR] Dependency installation failed.
    echo          Check your internet connection and Python setup.
    goto FAILED
)

echo.
echo  ------------------------------------------------------------------------
echo    STARTING IMAGE TO CLIPBOARD OCR
echo  ------------------------------------------------------------------------
echo.
echo    The OCR app will run independently in the background.
echo    You can close this launcher window without closing the OCR app.
echo.

where pyw >nul 2>nul
if errorlevel 1 (
    echo  [ERROR] Python windowless launcher (pyw) was not found.
    echo          Repair or reinstall Python 3.11/3.12 with the Python Launcher.
    goto FAILED
)

start "" %PYTHONW_CMD% "%~dp0image_to_clipboard_ocr.py"
if errorlevel 1 (
    echo  [ERROR] Windows could not start the OCR application.
    goto FAILED
)

echo  [OK] Launch command sent. The OCR app is running independently.
echo.
echo  You may close this CMD window now.
echo.
pause
exit /b 0

:FAILED
echo.
echo  ========================================================================
color 0C
echo    STARTUP FAILED - Review the error message above.
echo  ========================================================================
echo.
echo    Press any key to close this window...
pause >nul
exit /b 1
