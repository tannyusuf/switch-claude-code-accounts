# ============================================================
# VS Code - Claude Code Account Switcher
# ============================================================
# Description: Switch between personal and work Claude Code accounts in VS Code
# Platform: Windows PowerShell
# Author: Claude IDE Switcher Contributors
# License: MIT
# ============================================================

# ------------------------------------------------------------
# PERSONAL ACCOUNT
# ------------------------------------------------------------
# Launches VS Code with your personal Claude Code account
# Uses default VS Code settings and personal Claude configuration
#
# Usage:
#   code-personal                    # Open VS Code
#   code-personal .                  # Open current directory
#   code-personal C:\MyProject       # Open specific folder
#   code-personal file.txt           # Open specific file
# ------------------------------------------------------------

function code-personal {
    # Set personal Claude config directory
    $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-personal"
    
    # Launch VS Code with any arguments passed
    code $args
    
    # Clean up environment variable after launch
    $env:CLAUDE_CONFIG_DIR = $null
}

# ------------------------------------------------------------
# WORK ACCOUNT
# ------------------------------------------------------------
# Launches VS Code with your work Claude Code account
# Uses isolated profile for complete separation from personal
#
# Usage:
#   code-work                        # Open VS Code
#   code-work .                      # Open current directory
#   code-work C:\WorkProject         # Open specific folder
#   code-work file.txt               # Open specific file
# ------------------------------------------------------------

function code-work {
    # Set work Claude config directory
    $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-work"
    
    # Launch VS Code with any arguments passed
    code $args
    
    # Clean up environment variable after launch
    $env:CLAUDE_CONFIG_DIR = $null
}

# ============================================================
# NOTES
# ============================================================
# 1. First Launch Setup:
#    - Run 'code-personal' and login with personal Claude account
#    - Run 'code-work' and login with work Claude account
#
# 2. Configuration Locations:
#    Personal: C:\Users\YourName\.claude-personal\
#    Work:     C:\Users\YourName\.claude-work\
#
# 3. What Gets Isolated:
#    ✓ Claude Code login/API keys
#    ✓ Claude Code settings
#    ✗ VS Code settings (shared between both)
#    ✗ VS Code extensions (shared between both)
#
# 4. GitHub Account Switching:
#    - GitHub authentication is handled by VS Code separately
#    - Use VS Code's built-in account switcher for GitHub
#
# 5. Troubleshooting:
#    - If wrong account shows up, close VS Code completely
#    - Delete the config folder: Remove-Item -Recurse "$HOME\.claude-work"
#    - Launch again and re-login
#
# 6. Advanced: Complete VS Code Isolation (Optional)
#    If you also want separate VS Code settings/extensions:
#    
#    function code-work {
#        $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-work"
#        code --user-data-dir "$HOME\.vscode-work-profile" $args
#        $env:CLAUDE_CONFIG_DIR = $null
#    }
#
# ============================================================