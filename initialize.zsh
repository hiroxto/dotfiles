#!/usr/bin/env zsh

set -eu

script_dir="${0:A:h}"

print "Running dotfiles initialization scripts."

for file in "${script_dir}"/scripts/init/*.zsh; do
    # 変数やシェルオプションがほかのスクリプトに影響しないよう、別プロセスで実行する
    zsh "${file}"
done
