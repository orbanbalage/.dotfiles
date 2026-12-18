#!/bin/bash
# need to run in bash mode for bashisms, like [[ -f ]]

# abort on error:
# set -e
set -eE -o functrace

failure() {
  local lineno=$1
  local msg=$2
  echo "Failed at $lineno: $msg"
}
trap 'failure ${LINENO} "$BASH_COMMAND"' ERR

path=$(pwd)

# brew is step 0, probably already done
[[ ! -f $(which brew) ]] && echo "installing brew" &&  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# code cli for VSCode
[[ ! -f /usr/local/bin/code ]] && ln -sf /usr/local/bin/code "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"


# https://github.com/sbarex/SourceCodeSyntaxHighlight
brew install syntax-highlight
open '/Applications/Syntax Highlight.app'


# https://github.com/sbarex/QLMarkdown
brew install --cask qlmarkdown
open '/Applications/QLMarkdown.app'

read -s -k '?Quick Look extensions should be enabled now, you can check in _System preferences > Extensions > Quick Look_ // PRESS ANY KEY TO CONTINUE'


# ###
# OMZ + Feature-rich Syntax Highlighting for Zsh
# ###
[[ "omz not found" == $(which omz) ]] && sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"


# zsh-completions:
if [[ ! -d ${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions ]]; then
	# https://github.com/zsh-users/zsh-completions#oh-my-zsh
	git clone https://github.com/zsh-users/zsh-completions.git \
	  ${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions
fi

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
[[ "uv not found" == $(which uv) ]] && curl -LsSf https://astral.sh/uv/install.sh | sh

uv python install

# omz built-in colorize plugin needs Pygments, it's the default engine
# https://github.com/ohmyzsh/ohmyzsh/blob/master/plugins/colorize/README.md
echo "sudo to install Pygments with uv pip as system"
# Python >=3.9
sudo uv pip install Pygments --system

# Feature-rich Syntax Highlighting for Zsh
if [[ ! -d ${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/F-Sy-H ]]; then
	# https://github.com/z-shell/F-Sy-H#direct-source
	git clone https://github.com/z-shell/F-Sy-H.git \
	  ${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/F-Sy-H
fi


# ###
# macOS Settings Configuration as Code
# ###
[[ "cutler not found" == $(which cutler) ]] && curl -fsSL https://hitblast.github.io/cutler/install.sh | /bin/bash

[[ "bat not found" == $(which bat) ]] && brew install bat

bat -A /etc/hosts

cd $mypath

