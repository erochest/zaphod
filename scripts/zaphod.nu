#!/usr/bin/env nu
# Zaphod — Launch your agent from anywhere (nushell).
#
# Add to your config.nu:
#
#   source ~/a/zaphod/scripts/zaphod.nu
#
# Or put it in your autoload directory and source from config.nu.
#
# Usage:
#   zaphod                        # launch from current directory
#   zaphod --model sonnet         # override model
#   zaphod --resume               # resume last conversation
#   zaphod -- --some-claude-flag  # pass flags through

def zaphod [...args: string] {
    let target_dir = (pwd)
    cd ~/a/zaphod
    with-env { ENABLE_EXPERIMENTAL_MCP_CLI: "true" } {
        ^claude --permission-mode auto --add-dir $target_dir ...$args
    }
    cd $target_dir
}
