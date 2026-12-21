#!/bin/sh
printf '\033c\033]0;%s\a' tankserver
base_path="$(dirname "$(realpath "$0")")"
"$base_path/TankServer.x86_64" "$@"
