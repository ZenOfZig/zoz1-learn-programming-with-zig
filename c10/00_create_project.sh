#!/usr/bin/env bash

# https://zenofzig.com/book/c10-creating-a-project-zig-init.html

# check if there is first arg
if [ -z "$1" ]; then
  echo -e '\nYou need to provide a project name as the first argument.'
  echo -e 'Usage: ./00_create_project.sh <project_name>\n'
  exit 1
fi

echo -e "\nThis command will create a new Zig project in ./$1 directory."
read -p $'\nDo you want to create it? [Y/n] ' resp

case "$resp" in
[sS] | [yY] | "")
  echo -e "\nCreating..."
  mkdir -p "./$1"
  cd "./$1" || exit
  zig init --minimal
  ;;
*)
  echo "Operation cancelled."
  ;;
esac
