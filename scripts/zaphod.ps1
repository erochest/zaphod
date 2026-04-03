# Zaphod — Launch your agent from anywhere (PowerShell).
#
# Add to your $PROFILE:
#
#   . ~/a/zaphod/scripts/zaphod.ps1
#
# Or dot-source it from wherever you keep shell functions.
#
# Usage:
#   zaphod                    # launch from current directory
#   zaphod --model sonnet     # override model
#   zaphod --resume           # resume last conversation

function zaphod {
    $targetDir = (Get-Location).Path
    Push-Location ~/a/zaphod
    try {
        $env:ENABLE_EXPERIMENTAL_MCP_CLI = "true"
        claude --permission-mode auto --add-dir $targetDir @args
    } finally {
        Pop-Location
    }
}
