@echo off
setlocal EnableExtensions DisableDelayedExpansion
pushd "%~dp0" || exit /b 1

set "VENV_PYTHON=.venv\Scripts\python.exe"
set "PYTHON_CHECK=sys.implementation.name == 'cpython' and sys.version_info[:2] == (3, 12) and sysconfig.get_platform() == 'win-amd64'"

if exist "%VENV_PYTHON%" goto check_venv
if exist ".venv" goto invalid_venv

py -3.12 -I -c "import sys, sysconfig; sys.exit(not (%PYTHON_CHECK%))" >nul 2>&1
if not errorlevel 1 (
    py -3.12 -I -m venv .venv
    if errorlevel 1 goto failed
    goto check_venv
)

python -I -c "import sys, sysconfig; sys.exit(not (%PYTHON_CHECK%))" >nul 2>&1
if errorlevel 1 (
    echo Install Python 3.12 for Windows x86-64, then run setup.bat again. >&2
    goto failed
)
python -I -m venv .venv
if errorlevel 1 goto failed

:check_venv
"%VENV_PYTHON%" -I -c "import sys, sysconfig; sys.exit(not (%PYTHON_CHECK% and sys.prefix != sys.base_prefix))" >nul 2>&1
if errorlevel 1 goto invalid_venv

"%VENV_PYTHON%" -I -m pip --version >nul 2>&1
if errorlevel 1 (
    "%VENV_PYTHON%" -I -m ensurepip
    if errorlevel 1 goto failed
)

rem Ignore pip settings that could add other package indexes.
set "PIP_CONFIG_FILE=nul"
"%VENV_PYTHON%" -I -m pip --isolated --disable-pip-version-check --timeout 180 install --index-url https://pypi-mirror.gitverse.ru/simple/ -r requirements.txt
if errorlevel 1 goto failed
"%VENV_PYTHON%" -I -m pip --isolated check
if errorlevel 1 goto failed
"%VENV_PYTHON%" -I -X utf8 check_setup.py
if errorlevel 1 goto failed
"%VENV_PYTHON%" -I -m ipykernel install --sys-prefix --name rl-course --display-name "RL course (CPU)"
if errorlevel 1 goto failed

echo Setup complete. Start JupyterLab with .\%VENV_PYTHON% -m jupyterlab
popd
exit /b 0

:invalid_venv
echo The existing .venv is not a working Python 3.12 x86-64 Windows environment. >&2
echo Rename it and run setup.bat again. >&2

:failed
popd
exit /b 1
