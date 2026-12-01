#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

usage() {
    echo "Usage: $0 [all|neovim|tools|configs|shell]"
}

neovim() {
    bash "$ROOT/scripts/install-neovim.sh"
}
tools() {
    bash "$ROOT/scripts/install-cli-tools.sh"
    bash "$ROOT/scripts/install-python-tools.sh"
}
configs() { bash "$ROOT/scripts/link-configs.sh"; }
shell_setup() { bash "$ROOT/scripts/setup-shell.sh"; }

case "${1:-all}" in
    all) neovim; tools; configs; shell_setup ;;
    neovim|editors) neovim ;;
    tools) tools ;;
    configs) configs ;;
    shell) shell_setup ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
esac

echo "==> Done. Open a new shell after updating shell configuration. Launch nvim to install its plugins."
