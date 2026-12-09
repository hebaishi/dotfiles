#!/bin/sh
set -e
lazygit_version=0.67.0
install_dir=~/.local/bin

url="https://github.com/jesseduffield/lazygit/releases/download/v${lazygit_version}/lazygit_${lazygit_version}_linux_x86_64.tar.gz"
tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

curl -fsSL "$url" -o "$tmp_dir/lazygit.tar.gz"
tar -xzf "$tmp_dir/lazygit.tar.gz" -C "$tmp_dir" lazygit
mkdir -p "$install_dir"
install -m 755 "$tmp_dir/lazygit" "$install_dir/lazygit"
"$install_dir/lazygit" --version
