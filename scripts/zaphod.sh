#!/usr/bin/env bash
# Zaphod — Launch your agent from anywhere.
#
# This function starts Claude Code with Zaphod's full infrastructure
# (persona, rules, knowledge, skills, plugins) and adds your current
# working directory for code access.
#
# Setup:
#   Add this line to your ~/.bashrc or ~/.zshrc:
#
#     source "~/a/zaphod/scripts/zaphod.sh"
#
#   Then restart your terminal or run: source ~/.zshrc
#
# Usage:
#   zaphod                    # launch from current directory
#   zaphod --model sonnet     # override model
#   zaphod --resume           # resume last conversation
#
# Permission mode:
#   Uses --permission-mode auto by default. Auto mode runs a classifier
#   on every non-trivial action — safer than bypass, less interruptive
#   than default. If auto mode causes false positives, add specific allow
#   patterns to .claude/settings.local.json rather than disabling the
#   classifier entirely.

function zaphod() {
    local target_dir
    target_dir="$(pwd)"
    (cd "$(eval echo ~/a/zaphod)" && ENABLE_EXPERIMENTAL_MCP_CLI=true claude --permission-mode auto --add-dir "$target_dir" "$@")
}
