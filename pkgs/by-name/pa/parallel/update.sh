#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl nix-update

set -euo pipefail

version=$(curl -fL https://ftp.gnu.org/gnu/parallel/parallel-latest.tar.bz2 | tar -tjf - | sed  -n '1{s|/.*||; s|^parallel-||; p;}')

echo "version >> $version"
nix-update parallel --version "$version"
