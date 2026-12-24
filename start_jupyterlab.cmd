@echo off
setlocal
cd /d "%~dp0" || exit /b 1
set "JUPYTER_PATH=%CD%\.venv\share\jupyter"
set "LAB=%CD%\.venv\Scripts\python.exe"
if not exist ".venv\Lib\site-packages\jupyterlab\__main__.py" set "LAB=%LOCALAPPDATA%\AI-Agent-Study\venv\Scripts\python.exe"
if not exist "%LAB%" goto setup
if not exist "%JUPYTER_PATH%\kernels\ai-agent-course-lab\kernel.json" goto setup
"%LAB%" -m jupyterlab --ServerApp.root_dir="%CD%" --ServerApp.ip=127.0.0.1 %*
if not errorlevel 1 exit /b 0
:setup
echo See the setup instructions in README.md or README.zh-CN.md.
pause
exit /b 1
