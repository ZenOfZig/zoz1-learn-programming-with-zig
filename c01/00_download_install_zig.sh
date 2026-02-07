#!/usr/bin/env bash

# https://zenofzig.com/book/c1-installing-downloading-zig.html

echo -e '\nIf you don’t have Neovim, I recommend installing it as well: https://neovim.io/'
read -p $'\nDo you want to download and install Zig 0.15.2 in ~/bin? [Y/n] ' resp

case "$resp" in
[sS] | [yY] | "")
  echo -e "\nDownloading and extracting Zig..."
  cd ~/bin &&
    curl -LO https://ziglang.org/download/0.15.2/zig-x86_64-linux-0.15.2.tar.xz &&
    tar -xf zig-x86_64-linux-0.15.2.tar.xz &&
    rm zig-x86_64-linux-0.15.2.tar.xz

  if grep -Fxq 'export PATH="$HOME/bin/zig-x86_64-linux-0.15.2:$PATH"' ~/.bashrc; then
    echo "It was already added to ~/.bashrc"
  else
    echo 'export PATH="$HOME/bin/zig-x86_64-linux-0.15.2:$PATH"' >>~/.bashrc
    echo "Line added to ~/.bashrc"
  fi

  echo -e "\nOK =) Restart your terminal or run: source ~/.bashrc"
  echo -e "\nIf everything went well, running zig version will show 0.15.2"
  ;;
*)
  echo "Operation cancelled."
  ;;
esac
