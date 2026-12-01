#!/usr/bin/env bash
set -euo pipefail

source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
make_temp

install_ripgrep() {
    echo "==> Installing ripgrep"

    local tag
    local version

    tag="$(latest_tag BurntSushi/ripgrep)"
    version="${tag#v}"

    echo "    Version: $version"

    curl -fsSL \
        "https://github.com/BurntSushi/ripgrep/releases/download/${tag}/ripgrep-${version}-${RG_ARCH}.tar.gz" \
        -o "$TMP_DIR/rg.tar.gz"

    mkdir -p "$TMP_DIR/rg"

    tar -xzf "$TMP_DIR/rg.tar.gz" \
        -C "$TMP_DIR/rg"

    local rg_binary
    rg_binary="$(find "$TMP_DIR/rg" -type f -name rg -print -quit)"

    if [ -z "$rg_binary" ]; then
        echo "ERROR: rg binary was not found in downloaded archive."
        exit 1
    fi

    cp "$rg_binary" "$BIN_DIR/rg"
    chmod +x "$BIN_DIR/rg"

    echo "    Installed."
}

install_fd() {
    echo "==> Installing fd"

    local tag
    local version

    tag="$(latest_tag sharkdp/fd)"
    version="${tag#v}"

    echo "    Version: $version"

    curl -fsSL \
        "https://github.com/sharkdp/fd/releases/download/${tag}/fd-v${version}-${FD_ARCH}.tar.gz" \
        -o "$TMP_DIR/fd.tar.gz"

    mkdir -p "$TMP_DIR/fd"

    tar -xzf "$TMP_DIR/fd.tar.gz" \
        -C "$TMP_DIR/fd"

    local fd_binary
    fd_binary="$(find "$TMP_DIR/fd" -type f -name fd -print -quit)"

    if [ -z "$fd_binary" ]; then
        echo "ERROR: fd binary was not found in downloaded archive."
        exit 1
    fi

    cp "$fd_binary" "$BIN_DIR/fd"
    chmod +x "$BIN_DIR/fd"

    echo "    Installed."
}

install_fzf() {
    echo "==> Installing fzf"

    local tag version arch
    tag="$(latest_tag junegunn/fzf)"
    version="${tag#v}"
    case "$NVIM_ARCH" in
        x86_64) arch=amd64 ;;
        arm64) arch=arm64 ;;
    esac

    curl -fsSL \
        "https://github.com/junegunn/fzf/releases/download/${tag}/fzf-${version}-linux_${arch}.tar.gz" \
        -o "$TMP_DIR/fzf.tar.gz"
    tar -xzf "$TMP_DIR/fzf.tar.gz" -C "$TMP_DIR" fzf
    install -m 755 "$TMP_DIR/fzf" "$BIN_DIR/fzf"
}

if has rg; then echo '==> ripgrep already installed'; else install_ripgrep; fi
if has fd; then echo '==> fd already installed'; else install_fd; fi
if has fzf && fzf --bash >/dev/null 2>&1; then
    echo '==> fzf already installed'
else
    install_fzf
fi
