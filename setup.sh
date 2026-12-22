#!/bin/bash

# check to make sure this isn't running on my mac lol
# don't want to clobber my own files 
if [[ "$(uname)" == "Darwin" ]]; then
  echo "do not run this on your own machine, ya dingus"
  exit 1
fi

# shell
cp -n .config/omz/*.zsh ~/.oh-my-zsh/custom/
chmod +x ${HOME}/.config/omz/*.zsh

# git / gh  
mkdir -p ${HOME}/.config/gh
cp -n .gitconfig ${HOME}/.gitconfig
cp -n .config/gh/config.yaml ${HOME}/.config/gh/config.yaml

# claude 
mkdir -p ${HOME}/.claude
mkdir -p /workspaces/.claude-state
cp -n .claude/* /workspaces/.claude-state/

# aws
mkdir -p ${HOME}/.aws
cp -n .aws/* ${HOME}/.aws/
chmod 600 ${HOME}/.aws/config

echo "Setup complete, have a nice day"