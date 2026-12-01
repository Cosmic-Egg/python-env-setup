# Python Env Setup

Set up Neovim with the configuration in this repository, fzf, ripgrep, fd, uv,
Ruff, Pyrefly, and IPython. The installer runs without sudo on Linux x86-64 and ARM64,
including WSL. It needs Bash, Git, curl, tar, and access to GitHub and PyPI.

```sh
git clone --branch v2 https://github.com/Cosmic-Egg/python-env-setup.git
cd python-env-setup
./install.sh
```

Open a new shell and run `nvim`. Neovim installs its plugins on the first launch.
The installer uses Neovim 0.12 or newer and puts downloaded commands in
`~/.local/bin`. It links the repo's Neovim config into
`${XDG_CONFIG_HOME:-$HOME/.config}/nvim` and backs up any existing config at that
path. Keep the checkout in place so the link stays valid.

Use `./install.sh neovim`, `./install.sh tools`, `./install.sh configs`, or
`./install.sh shell` to run an individual step. `bash installer.sh` also runs
the same setup.

## Python REPL

Open a Python file in Neovim and press `Space r r` to toggle the REPL.
Press `Space r l` to send the current line, or select code in Visual mode and
press `Space r s`. Press `Space r R` to restart the REPL.

Iron runs `ipython` from your PATH. If you already ran the installer, run
`./install.sh tools` to add IPython. To use your project's packages in the
REPL, install IPython in that project's virtual environment and activate it
before launching Neovim.
