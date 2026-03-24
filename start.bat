@echo off
REM Try Windows py launcher first, then python, otherwise print helpful guidance.
where py >nul 2>nul
if %errorlevel%==0 (
  py -3 main.py %*
  exit /b %errorlevel%
)
where python >nul 2>nul
if %errorlevel%==0 (
  python main.py %*
  exit /b %errorlevel%
)
echo Python 3.8+ was not found on your PATH.
echo Install Python from https://www.python.org/ and enable "Add Python to PATH" during the installer, or use the 'py' launcher.
exit /b 1
