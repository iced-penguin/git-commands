#!/bin/bash

install_dir="$HOME/.local/bin"
mkdir -p "$install_dir"

find "$install_dir" -maxdepth 1 -type l ! -exec test -e {} \; -delete 2>/dev/null

for file in git-*; do
  target="$install_dir/$file"

  if [ -e "$target" ] || [ -L "$target" ]; then
    echo "$file is already installed. Skip."
    continue
  fi

  echo "Installing $file..."
  chmod +x "$file"
  ln -s "$(pwd)/$file" "$target"
done
