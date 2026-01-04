# ============================================================
# Windsurf - Claude Code Account Switcher
# ============================================================
# Description: Switch between personal and work Claude Code accounts in Windsurf
# Platform: Windows PowerShell
# Author: Claude IDE Switcher Contributors
# License: MIT
# ============================================================

# ------------------------------------------------------------
# PERSONAL ACCOUNT
# ------------------------------------------------------------
# Launches Windsurf with your personal Claude Code account
# Uses default Windsurf settings and personal Claude configuration
#
# Usage:
#   windsurf-personal                    # Open Windsurf
#   windsurf-personal .                  # Open current directory
#   windsurf-personal C:\MyProject       # Open specific folder
#   windsurf-personal file.txt           # Open specific file
# ------------------------------------------------------------

function windsurf-personal {
    # Set personal Claude config directory
    $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-personal"
    
    # Launch Windsurf with any arguments passed
    windsurf $args
    
    # Clean up environment variable after launch
    $env:CLAUDE_CONFIG_DIR = $null
}

# ------------------------------------------------------------
# WORK ACCOUNT
# ------------------------------------------------------------
# Launches Windsurf with your work Claude Code account
# Uses isolated profile for complete separation from personal
#
# Usage:
#   windsurf-work                        # Open Windsurf
#   windsurf-work .                      # Open current directory
#   windsurf-work C:\WorkProject         # Open specific folder
#   windsurf-work file.txt               # Open specific file
# ------------------------------------------------------------

function windsurf-work {
    # Set work Claude config directory
    $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-work"
    
    # Launch Windsurf with any arguments passed
    windsurf $args
    
    # Clean up environment variable after launch
    $env:CLAUDE_CONFIG_DIR = $null
}

# ============================================================
# NOTES
# ============================================================
# 1. First Launch Setup:
#    - Run 'windsurf-personal' and login with personal Claude account
#    - Run 'windsurf-work' and login with work Claude account
#
# 2. Configuration Locations:
#    Personal: C:\Users\YourName\.claude-personal\
#    Work:     C:\Users\YourName\.claude-work\
#
# 3. What Gets Isolated:
#    ✓ Claude Code login/API keys
#    ✓ Claude Code settings
#    ✗ Windsurf settings (shared between both)
#    ✗ Windsurf extensions (shared between both)
#
# 4. GitHub Account Switching:
#    - GitHub authentication is handled by Windsurf separately
#    - Use Windsurf's built-in account switcher for GitHub
#
# 5. Windsurf AI vs Claude Code:
#    - This switcher is specifically for Claude Code extension
#    - Windsurf's built-in AI (Cascade) uses different authentication
#    - Both can coexist without conflicts
#
# 6. Troubleshooting:
#    - If wrong account shows up, close Windsurf completely
#    - Delete the config folder: Remove-Item -Recurse "$HOME\.claude-work"
#    - Launch again and re-login
#
# 7. Command Line Tool:
#    - Make sure 'windsurf' command is in your PATH
#    - Check with: Get-Command windsurf
#    - If not found, add Windsurf bin folder to PATH or use full path
#
# 8. Advanced: Complete Windsurf Isolation (Optional)
#    If you also want separate Windsurf settings/extensions:
#    
#    function windsurf-work {
#        $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-work"
#        
#        # Windsurf's user data directory for complete isolation
#        $workProfile = "$HOME\.windsurf-work-profile"
#        
#        windsurf --user-data-dir $workProfile $args
#        
#        $env:CLAUDE_CONFIG_DIR = $null
#    }
#
#    Note: First launch will require setting up Windsurf from scratch
#
# ============================================================