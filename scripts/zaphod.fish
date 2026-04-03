#!/usr/bin/env fish
# Zaphod — Launch your agent from anywhere (fish shell).
#
# Fish auto-loads functions from ~/.config/fish/functions/.
# Copy or link this file there:
#
#   cp ~/a/zaphod/scripts/zaphod.fish ~/.config/fish/functions/zaphod.fish
#   # or:
#   ln -s ~/a/zaphod/scripts/zaphod.fish ~/.config/fish/functions/zaphod.fish
#
# Usage:
#   zaphod                    # launch from current directory
#   zaphod --model sonnet     # override model
#   zaphod --resume           # resume last conversation

function zaphod --description "Launch Zaphod full-stack agent from any directory"
    set -l target_dir (pwd)
    cd ~/a/zaphod
    ENABLE_EXPERIMENTAL_MCP_CLI=true claude --permission-mode auto --add-dir $target_dir $argv
    set -l exit_code $status
    cd $target_dir
    return $exit_code
end
