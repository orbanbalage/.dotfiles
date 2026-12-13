#!/bin/bash
# need to run in bash mode for bashisms, like [[ -f ]]

# abort on error:
# set -e

path=$(pwd)

# brew is step 0, probably already done
[[ ! -f $(which brew) ]] && echo "installing brew" &&  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# code cli for VSCode
[[ ! -f /usr/local/bin/code ]] && ln -sf /usr/local/bin/code "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"


# ###
# OMZ + Feature-rich Syntax Highlighting for Zsh
# ###
[[ "omz not found" == $(which omz) ]] && sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"


# https://github.com/zsh-users/zsh-completions#oh-my-zsh
git clone https://github.com/zsh-users/zsh-completions.git \
  ${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions

# vim themes
# moved to stow...
#mkdir ~/.vimrc
#cd ~/.vimrc
#git clone "https://github.com/tomasr/molokai"
#git clone "https://github.com/ku1ik/vim-monokai"
#git clone "https://github.com/gosukiwi/vim-atom-dark"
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

cd $mypath

