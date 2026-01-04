# ============================================================
# Antigravity - Claude Code Account Switcher
# ============================================================
# Description: Switch between personal and work Claude Code accounts in Antigravity
# Platform: Windows PowerShell
# Author: Claude IDE Switcher Contributors
# License: MIT
# ============================================================

# ------------------------------------------------------------
# PERSONAL ACCOUNT
# ------------------------------------------------------------
# Launches Antigravity with your personal Claude Code account
# Uses default Antigravity settings and personal Claude configuration
#
# Usage:
#   antigravity-personal                    # Open Antigravity
#   antigravity-personal .                  # Open current directory
#   antigravity-personal C:\MyProject       # Open specific folder
#   antigravity-personal file.txt           # Open specific file
# ------------------------------------------------------------

function antigravity-personal {
    # Set personal Claude config directory
    $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-personal"
    
    # Launch Antigravity with any arguments passed
    antigravity $args
    
    # Clean up environment variable after launch
    $env:CLAUDE_CONFIG_DIR = $null
}

# ------------------------------------------------------------
# WORK ACCOUNT
# ------------------------------------------------------------
# Launches Antigravity with your work Claude Code account
# Uses isolated profile for complete separation from personal
#
# Usage:
#   antigravity-work                        # Open Antigravity
#   antigravity-work .                      # Open current directory
#   antigravity-work C:\WorkProject         # Open specific folder
#   antigravity-work file.txt               # Open specific file
#
# NOTE: This only switches Claude Code account
# For Google account switching, use antigravity-google-switcher.ps1
# ------------------------------------------------------------

function antigravity-work {
    # Set work Claude config directory
    $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-work"
    
    # Launch Antigravity with any arguments passed
    antigravity $args
    
    # Clean up environment variable after launch
    $env:CLAUDE_CONFIG_DIR = $null
}

# ============================================================
# NOTES
# ============================================================
# 1. First Launch Setup:
#    - Run 'antigravity-personal' and login with personal Claude account
#    - Run 'antigravity-work' and login with work Claude account
#
# 2. Configuration Locations:
#    Personal: C:\Users\YourName\.claude-personal\
#    Work:     C:\Users\YourName\.claude-work\
#
# 3. What Gets Isolated:
#    ✓ Claude Code login/API keys
#    ✓ Claude Code settings
#    ✗ Antigravity settings (shared between both)
#    ✗ Antigravity extensions (shared between both)
#    ✗ Google account (shared between both)
#
# 4. Google Account Switching:
#    - This script does NOT switch Google accounts
#    - Google login remains the same across both profiles
#    - For Google account switching, use: antigravity-google-switcher.ps1
#
# 5. GitHub Account Switching:
#    - GitHub authentication is handled by Antigravity separately
#    - Use Antigravity's built-in account switcher for GitHub
#
# 6. Troubleshooting:
#    - If wrong account shows up, close Antigravity completely
#    - Delete the config folder: Remove-Item -Recurse "$HOME\.claude-work"
#    - Launch again and re-login
#
# 7. Command Line Tool:
#    - Make sure 'antigravity' command is in your PATH
#    - Check with: Get-Command antigravity
#    - Common location: C:\Users\YourName\AppData\Local\Programs\antigravity\
#
# 8. When to Use This vs Google Switcher:
#    
#    Use this (antigravity-switcher.ps1) when:
#    - You only need to switch Claude Code accounts
#    - You use the same Google account for both personal and work
#    - You want lightweight switching without profile isolation
#
#    Use antigravity-google-switcher.ps1 when:
#    - You need to switch both Claude AND Google accounts
#    - You have separate personal and work Google accounts
#    - You want complete isolation including browser data
#
# ============================================================