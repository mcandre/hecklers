#!/bin/sh
unset IFS
set -eu

XDG_BIN_HOME="${XDG_BIN_HOME:-$HOME/.local/bin}"

mkdir -p "$XDG_BIN_HOME"

curl --proto '=https' --tlsv1.2 -sSLfo "$XDG_BIN_HOME/reencode" https://raw.githubusercontent.com/mcandre/hecklers/refs/heads/main/bin/reencode
curl --proto '=https' --tlsv1.2 -sSLfo "$XDG_BIN_HOME/resolution" https://raw.githubusercontent.com/mcandre/hecklers/refs/heads/main/bin/resolution

chmod +x \
    "$XDG_BIN_HOME/reencode" \
    "$XDG_BIN_HOME/resolution"
