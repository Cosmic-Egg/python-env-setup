#!/usr/bin/env bash
set -euo pipefail

source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

install_neovim() {
    echo "==> Installing Neovim"

    local install_dir="$OPT_DIR/nvim"
    make_temp

    curl -fsSL \
        "https://github.com/neovim/neovim/releases/latest/download/nvim-linux-${NVIM_ARCH}.tar.gz" \
        -o "$TMP_DIR/nvim.tar.gz"

    mkdir -p "$TMP_DIR/nvim"

    tar -xzf "$TMP_DIR/nvim.tar.gz" \
        --strip-components=1 \
        -C "$TMP_DIR/nvim"

    "$TMP_DIR/nvim/bin/nvim" --headless -u NONE '+if !has("nvim-0.12") | cquit | endif' +qa

    rm -rf "$install_dir"
    mv "$TMP_DIR/nvim" "$install_dir"

    ln -sfn "$install_dir/bin/nvim" "$BIN_DIR/nvim"

    echo "    Installed."
}

if has nvim && nvim --headless -u NONE '+if !has("nvim-0.12") | cquit | endif' +qa; then
    echo "==> Neovim 0.12 or newer already installed"
else
    install_neovim
fi
