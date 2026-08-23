#!/bin/bash

install_dir="$HOME/.local/bin"
mkdir -p "$install_dir"

for file in git-*; do
  target="$install_dir/$file"

  echo "Installing $file..."
  chmod +x "$file"
  ln -sf "$(pwd)/$file" "$target"
done
