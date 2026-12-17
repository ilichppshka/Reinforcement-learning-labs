#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

index_url=https://pypi-mirror.gitverse.ru/simple/
venv_python=.venv/bin/python
version_check='import sys; sys.exit(not (sys.implementation.name == "cpython" and sys.version_info[:2] == (3, 12)))'

if [[ ! -e .venv && ! -L .venv ]]; then
    for python in python3.12 python3 python; do
        if "$python" -I -c "$version_check" >/dev/null 2>&1; then
            "$python" -I -m venv .venv
            break
        fi
    done
    if [[ ! -e .venv ]]; then
        echo "Install CPython 3.12 with venv and run bash setup.sh again." >&2
        exit 1
    fi
fi

if [[ ! -x "$venv_python" ]] || ! "$venv_python" -I -c "$version_check" ||
   ! "$venv_python" -I -c 'import sys; sys.exit(sys.prefix == sys.base_prefix)'; then
    echo "The existing .venv is not a Python 3.12 virtual environment. Move it aside and rerun setup.sh." >&2
    exit 1
fi

if ! "$venv_python" -I -m pip --version >/dev/null 2>&1; then
    "$venv_python" -I -m ensurepip
fi

# Ignore other indexes from pip configuration and environment variables.
export PIP_CONFIG_FILE=/dev/null
pip_cmd=("$venv_python" -I -m pip --isolated --disable-pip-version-check)
"${pip_cmd[@]}" --timeout 180 install --index-url "$index_url" -r requirements.txt
"${pip_cmd[@]}" check
"$venv_python" -I -X utf8 check_setup.py
"$venv_python" -I -m ipykernel install --sys-prefix --name rl-course --display-name "RL course (CPU)"

echo "Setup complete. Start JupyterLab with .venv/bin/python -m jupyterlab"
