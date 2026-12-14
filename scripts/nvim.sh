#!/usr/bin/env bash

nvim() {
  local target="$1"
  local owner
  owner=$(stat -c %U "$target" 2>/dev/null)

  if [ "$owner" = "root" ]; then
    sudoedit "$target"
    return
  fi

  command nvim "$target"
}
