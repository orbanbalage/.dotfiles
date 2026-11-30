#!/bin/zsh

# brew is step 0, probably already done
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"


# ###
# OMZ + Feature-rich Syntax Highlighting for Zsh
# ###
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"


# init pyenv first?
# brew install pyenv

# no, 🦀 Rust ftw, let's move to uv
# uv is a Python package and project manager from Astral 
# that replaces pip, pip-tools, pyenv, and virtualenv with one tool.
# https://docs.astral.sh/uv/
curl -LsSf https://astral.sh/uv/install.sh | sh

uv python install

# Python >=3.9
sudo uv pip install Pygments --system

# /Users/orbanbalage/.oh-my-zsh/custom/plugins
cd "${ZSH_CUSTOM:-$ZSH/custom}/plugins"
git clone "https://github.com/z-shell/F-Sy-H.git"


# ###
# macOS Settings Configuration as Code
# ###
curl -fsSL https://hitblast.github.io/cutler/install.sh | /bin/bash

brew install bat

bat -A /etc/hosts
