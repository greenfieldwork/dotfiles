#!/bin/bash

# check to make sure this isn't running on my mac lol
# don't want to clobber my own files 
if [[ "$(uname)" == "Darwin" ]]; then
  echo "do not run this on your own machine, ya dingus"
  exit 1
fi

# dirs
mkdir -p ${HOME}/.claude
mkdir -p ${HOME}/.config/gh
mkdir -p ${HOME}/.config/omz

# shell
cp -n .config/omz/*.zsh ${HOME}/.config/omz/
chmod +x ${HOME}/.config/omz/*.zsh

# git / gh  
cp -n .gitconfig ${HOME}/.gitconfig
cp -n .config/gh/config.yaml ${HOME}/.config/gh/config.yaml

# claude 
cp -n .claude/* ${HOME}/.claude/

echo "Setup complete, have a nice day"