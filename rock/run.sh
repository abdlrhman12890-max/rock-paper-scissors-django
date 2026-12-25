#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"

VENV_DIR="$PROJECT_DIR/venv"

if [ -d "$VENV_DIR" ]; then
    echo "[*] Removing existing venv..."
    rm -rf "$VENV_DIR"
fi

echo "[*] Creating new venv..."
if command -v python3 >/dev/null 2>&1; then
    PYTHON_BIN="python3"
else
    PYTHON_BIN="python"
fi

"$PYTHON_BIN" -m venv "$VENV_DIR"
VENV_PYTHON="$VENV_DIR/bin/python"

echo "[*] Installing Django..."
"$VENV_PYTHON" -m pip install --upgrade pip
"$VENV_PYTHON" -m pip install django

echo "[*] Applying migrations..."
"$VENV_PYTHON" manage.py migrate

echo "[*] Starting server..."
"$VENV_PYTHON" manage.py runserver
