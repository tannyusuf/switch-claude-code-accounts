# ============================================================
# Cursor - Claude Code Account Switcher
# ============================================================
# Description: Switch between personal and work Claude Code accounts in Cursor
# Platform: Windows PowerShell
# Author: Claude IDE Switcher Contributors
# License: MIT
# ============================================================

# ------------------------------------------------------------
# PERSONAL ACCOUNT
# ------------------------------------------------------------
# Launches Cursor with your personal Claude Code account
# Uses default Cursor settings and personal Claude configuration
#
# Usage:
#   cursor-personal                    # Open Cursor
#   cursor-personal .                  # Open current directory
#   cursor-personal C:\MyProject       # Open specific folder
#   cursor-personal file.txt           # Open specific file
# ------------------------------------------------------------

function cursor-personal {
    # Set personal Claude config directory
    $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-personal"
    
    # Launch Cursor with any arguments passed
    cursor $args
    
    # Clean up environment variable after launch
    $env:CLAUDE_CONFIG_DIR = $null
}

# ------------------------------------------------------------
# WORK ACCOUNT
# ------------------------------------------------------------
# Launches Cursor with your work Claude Code account
# Uses isolated profile for complete separation from personal
#
# Usage:
#   cursor-work                        # Open Cursor
#   cursor-work .                      # Open current directory
#   cursor-work C:\WorkProject         # Open specific folder
#   cursor-work file.txt               # Open specific file
# ------------------------------------------------------------

function cursor-work {
    # Set work Claude config directory
    $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-work"
    
    # Launch Cursor with any arguments passed
    cursor $args
    
    # Clean up environment variable after launch
    $env:CLAUDE_CONFIG_DIR = $null
}

# ============================================================
# NOTES
# ============================================================
# 1. First Launch Setup:
#    - Run 'cursor-personal' and login with personal Claude account
#    - Run 'cursor-work' and login with work Claude account
#
# 2. Configuration Locations:
#    Personal: C:\Users\YourName\.claude-personal\
#    Work:     C:\Users\YourName\.claude-work\
#
# 3. What Gets Isolated:
#    ✓ Claude Code login/API keys
#    ✓ Claude Code settings
#    ✗ Cursor settings (shared between both)
#    ✗ Cursor extensions (shared between both)
#
# 4. GitHub Account Switching:
#    - GitHub authentication is handled by Cursor separately
#    - Use Cursor's built-in account switcher for GitHub
#
# 5. Cursor AI vs Claude Code:
#    - This switcher is specifically for Claude Code extension
#    - Cursor's built-in AI uses different authentication
#    - Both can coexist without conflicts
#
# 6. Troubleshooting:
#    - If wrong account shows up, close Cursor completely
#    - Delete the config folder: Remove-Item -Recurse "$HOME\.claude-work"
#    - Launch again and re-login
#
# 7. Advanced: Complete Cursor Isolation (Optional)
#    If you also want separate Cursor settings/extensions:
#    
#    function cursor-work {
#        $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-work"
#        
#        # Cursor's user data directory for complete isolation
#        $workProfile = "$HOME\.cursor-work-profile"
#        
#        cursor --user-data-dir $workProfile $args
#        
#        $env:CLAUDE_CONFIG_DIR = $null
#    }
#
#    Note: First launch will require setting up Cursor from scratch
#
# ==========================================================