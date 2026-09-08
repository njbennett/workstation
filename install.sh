#!/bin/zsh
set -eux

ln -sf ~/workspace/workstation/.zshrc ~/.zshrc
ln -sf ~/workspace/workstation/.gitconfig ~/.gitconfig
ln -sf ~/workspace/workstation/.git-authors ~/.git-authors

brew update
arch -arm64 brew bundle
brew bundle --force cleanup

# local AI: run ollama, pull qwen, point pi at the local model
brew services start ollama
until ollama list >/dev/null 2>&1; do sleep 1; done
ollama pull qwen3-coder
mkdir -p ~/.pi/agent
ln -sf ~/workspace/workstation/pi/models.json ~/.pi/agent/models.json
ln -sf ~/workspace/workstation/pi/settings.json ~/.pi/agent/settings.json

mise use erlang@26.2.5.2
mise use elixir@1.17.2-otp-26
mise use lua@5.1.5
mise use nodejs@20.11.1
mise prune

mkdir -p ~/.config/nvim
ln -sf ~/workspace/workstation/init.lua ~/.config/nvim/init.lua
ln -sf ~/workspace/workstation/lazy-lock.json ~/.config/nvim/lazy-lock.json
nvim -es ./update-plugins.txt

mix archive.install hex phx_new --force

/Library/Developer/CommandLineTools/usr/bin/python3 -m pip install --upgrade pip
python3 -m pip install --user --upgrade gigalixir

mise use -g rust
