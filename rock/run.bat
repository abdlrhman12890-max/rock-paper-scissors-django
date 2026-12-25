@echo off
setlocal
cd /d "%~dp0"
title Rock Paper Scissors

set "PY=python"
where python >nul 2>nul
if errorlevel 1 set "PY=py -3"
%PY% --version >nul 2>nul
if errorlevel 1 goto nopython

if not exist "venv\Scripts\python.exe" (
    echo First run: creating a private Python environment in this folder...
    %PY% -m venv venv
    if errorlevel 1 goto venvfail
)

set "VPY=venv\Scripts\python.exe"
"%VPY%" -c "import django" >nul 2>nul
if errorlevel 1 (
    echo Installing Django. The first run needs internet...
    "%VPY%" -m pip install --disable-pip-version-check --quiet django
    if errorlevel 1 goto pipfail
)

echo Preparing the database...
"%VPY%" manage.py migrate --noinput

echo Starting the server on http://127.0.0.1:8000/
start "" cmd /c "timeout /t 3 >nul & start http://127.0.0.1:8000/"
echo Keep this window open while you play. Closing it stops the game.
"%VPY%" manage.py runserver 127.0.0.1:8000
goto end

:nopython
echo.
echo Python is not installed, or it is not on PATH.
echo Install Python 3.10 or newer from https://www.python.org/downloads/
echo and tick "Add python.exe to PATH" during setup, then run this file again.
echo.
pause
exit /b 1

:venvfail
echo.
echo Could not create the virtual environment (venv) in this folder.
echo If Python was installed without the venv module, reinstall it from python.org.
echo.
pause
exit /b 1

:pipfail
echo.
echo Could not install Django. Check the internet connection and run this file again.
echo.
pause
exit /b 1

:end
echo.
echo Server stopped.
pause
