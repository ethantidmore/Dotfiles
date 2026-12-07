#!/bin/bash

for pair in \
  ".Xresources:$HOME/.Xresources" \
  ".fehbg:$HOME/.fehbg" \
  ".xinitrc:$HOME/.xinitrc" \
  ".zshrc:$HOME/.zshrc" \
  "bspwmrc:$HOME/.config/bspwm/bspwmrc" \
  "config.ini:$HOME/.config/polybar/config.ini" \
  "init.lua:$HOME/.config/nvim/init.lua" \
  "picom.conf:$HOME/.config/picom.conf" \
  "rc.conf:$HOME/.config/ranger/rc.conf" \
  "settings.ini:$HOME/.config/gtk-3.0/settings.ini" \
  "sxhkdrc:$HOME/.config/sxhkd/sxhkdrc" \
  easyeffects/db/* \
  scripts/*; do
  if [[ "$pair" == *:* ]]; then
    src="${pair%%:*}"
    dst="${pair#*:}"
  elif [[ "$pair" == easyeffects/db/* ]]; then
    src="$pair"
    dst="$HOME/.config/$pair"
  else
    src="$pair"
    dst="$HOME/.local/bin/$(basename "$pair")"
  fi
  diff -u --color=always "$src" "$dst"
done
