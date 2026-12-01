#!/usr/bin/env bash
set -euo pipefail

source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
make_temp

install_uv() {
    echo "==> Installing uv"

    curl -LsSf https://astral.sh/uv/install.sh \
        -o "$TMP_DIR/uv-install.sh"

    UV_INSTALL_DIR="$BIN_DIR" UV_NO_MODIFY_PATH=1 sh "$TMP_DIR/uv-install.sh"

    export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

    echo "    Installed."
}

install_ruff() {
    echo "==> Installing Ruff"

    UV_TOOL_BIN_DIR="$BIN_DIR" uv tool install ruff@latest

    echo "    Installed."
}

install_pyrefly() {
    echo "==> Installing Pyrefly"

    UV_TOOL_BIN_DIR="$BIN_DIR" uv tool install pyrefly@latest

    echo "    Installed."
}

install_ipython() {
    echo "==> Installing IPython"

    UV_TOOL_BIN_DIR="$BIN_DIR" uv tool install ipython@latest

    echo "    Installed."
}

if has uv; then echo '==> uv already installed'; else install_uv; fi
if has ruff; then echo '==> Ruff already installed'; else install_ruff; fi
if has pyrefly; then echo '==> Pyrefly already installed'; else install_pyrefly; fi
if has ipython; then echo '==> IPython already installed'; else install_ipython; fi
