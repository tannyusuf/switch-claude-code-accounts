# ============================================================
# Antigravity - Claude Code + Google Account Switcher
# ============================================================
# Description: Switch between personal and work Claude Code AND Google accounts
# Platform: Windows PowerShell
# Author: Claude IDE Switcher Contributors
# License: MIT
# ============================================================

# ------------------------------------------------------------
# PERSONAL ACCOUNT (Claude + Google)
# ------------------------------------------------------------
# Launches Antigravity with your personal Claude Code account
# Uses default Antigravity settings and personal Claude configuration
# Google account remains in default browser profile
#
# Usage:
#   antigravity-personal-google                    # Open Antigravity
#   antigravity-personal-google .                  # Open current directory
#   antigravity-personal-google C:\MyProject       # Open specific folder
#   antigravity-personal-google file.txt           # Open specific file
# ------------------------------------------------------------

function antigravity-personal-google {
    # Set personal Claude config directory
    $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-personal"
    
    # Launch Antigravity with default profile (personal Google account)
    antigravity $args
    
    # Clean up environment variable after launch
    $env:CLAUDE_CONFIG_DIR = $null
}

# ------------------------------------------------------------
# WORK ACCOUNT (Claude + Google)
# ------------------------------------------------------------
# Launches Antigravity with your work Claude Code AND work Google account
# Uses completely isolated profile including:
# - Work Claude Code account
# - Work Google account
# - Separate browser data, cookies, cache
# - Independent extensions and settings
#
# Usage:
#   antigravity-work-google                        # Open Antigravity
#   antigravity-work-google .                      # Open current directory
#   antigravity-work-google C:\WorkProject         # Open specific folder
#   antigravity-work-google file.txt               # Open specific file
# ------------------------------------------------------------

function antigravity-work-google {
    # Set work Claude config directory
    $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-work"
    
    # Isolated profile directory for complete separation
    # This includes browser data, Google login, cookies, etc.
    $workProfile = "$HOME\.antigravity-work-profile"
    
    # Launch Antigravity with isolated user data directory
    antigravity --user-data-dir $workProfile $args
    
    # Clean up environment variable after launch
    $env:CLAUDE_CONFIG_DIR = $null
}

# ============================================================
# NOTES
# ============================================================
# 1. First Launch Setup:
#    
#    Personal Account:
#    - Run 'antigravity-personal-google'
#    - Login with personal Claude Code account
#    - Login with personal Google account (if needed)
#    
#    Work Account:
#    - Run 'antigravity-work-google'
#    - First launch will create a fresh Antigravity instance
#    - Login with work Claude Code account
#    - Login with work Google account
#    - Install any needed extensions (they won't be shared with personal)
#
# 2. Configuration Locations:
#    Personal Claude: C:\Users\YourName\.claude-personal\
#    Work Claude:     C:\Users\YourName\.claude-work\
#    Work Profile:    C:\Users\YourName\.antigravity-work-profile\
#
# 3. What Gets Isolated:
#    ✓ Claude Code login/API keys
#    ✓ Claude Code settings
#    ✓ Google account login
#    ✓ Browser cookies and cache
#    ✓ Antigravity settings
#    ✓ Antigravity extensions
#    ✓ Browsing history
#    ✓ All browser data
#
# 4. Complete Isolation:
#    - Work profile is completely separate from personal
#    - It's like having two different computers
#    - Changes in one profile don't affect the other
#    - You can be logged into different Google accounts simultaneously
#
# 5. Storage Impact:
#    - Work profile will take additional disk space
#    - Expect 200-500MB for the isolated profile
#    - Extensions installed in work profile are separate
#    - Cache and temporary files are isolated
#
# 6. GitHub Account Switching:
#    - GitHub authentication is isolated per profile
#    - Login to personal GitHub in personal profile
#    - Login to work GitHub in work profile
#    - No manual switching needed between sessions
#
# 7. Troubleshooting:
#    
#    Wrong Claude account:
#    - Close Antigravity
#    - Delete: Remove-Item -Recurse "$HOME\.claude-work"
#    - Relaunch and re-login
#    
#    Wrong Google account:
#    - Close Antigravity
#    - Delete: Remove-Item -Recurse "$HOME\.antigravity-work-profile"
#    - Relaunch and re-login to both Claude and Google
#    
#    Profile corrupted:
#    - Delete both folders above
#    - Relaunch and setup from scratch
#
# 8. Performance Considerations:
#    - First launch of work profile will be slower (creating new profile)
#    - Subsequent launches are normal speed
#    - Both profiles can run simultaneously
#    - Each profile uses independent resources
#
# 9. When to Use This:
#    
#    Use this Google switcher when:
#    ✓ You have separate work and personal Google accounts
#    ✓ You need complete isolation between work and personal
#    ✓ You want different extensions in each environment
#    ✓ You don't want work and personal data to mix
#    ✓ You need to switch GitHub accounts too
#    
#    Use regular antigravity-switcher.ps1 when:
#    ✓ You only need to switch Claude Code accounts
#    ✓ You use the same Google account everywhere
#    ✓ You want lightweight switching
#
# 10. Advanced: Multiple Work Profiles
#     You can create multiple isolated profiles:
#     
#     function antigravity-work-client1 {
#         $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-work"
#         $workProfile = "$HOME\.antigravity-client1-profile"
#         antigravity --user-data-dir $workProfile $args
#         $env:CLAUDE_CONFIG_DIR = $null
#     }
#     
#     function antigravity-work-client2 {
#         $env:CLAUDE_CONFIG_DIR = "$HOME\.claude-work"
#         $workProfile = "$HOME\.antigravity-client2-profile"
#         antigravity --user-data-dir $workProfile $args
#         $env:CLAUDE_CONFIG_DIR = $null
#     }
#
# ============================================================