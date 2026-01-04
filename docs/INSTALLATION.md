# 📦 Installation Guide

Complete step-by-step guide to install and configure Claude IDE Switcher on Windows.

## Table of Contents

- [Prerequisites](#prerequisites)
- [Installation Steps](#installation-steps)
- [Configuration](#configuration)
- [Verification](#verification)
- [Troubleshooting](#troubleshooting)

## Prerequisites

### Required

- **Windows 10 or Windows 11**
- **PowerShell 5.1 or higher**
  - Check version: `$PSVersionTable.PSVersion`
  - PowerShell comes pre-installed on Windows

### Optional (at least one required)

- VS Code
- Cursor
- Windsurf
- Antigravity

## Installation Steps

### Step 1: Check PowerShell Version

Open PowerShell and run:

```powershell
$PSVersionTable.PSVersion
```

You should see version 5.1 or higher. Example output:

```
Major  Minor  Build  Revision
-----  -----  -----  --------
5      1      19041  2364
```

### Step 2: Check if Profile Exists

```powershell
Test-Path $PROFILE
```

- If it returns `True`: Your profile exists
- If it returns `False`: You need to create it

### Step 3: Create Profile (if needed)

```powershell
# Create profile file
New-Item -Path $PROFILE -Type File -Force

# Open in Notepad
notepad $PROFILE
```

### Step 4: Clone the Repository

```powershell
# Navigate to your preferred location
cd C:\Users\YourName\Documents

# Clone the repository
git clone https://github.com/yourusername/claude-ide-switcher.git

# Navigate into the folder
cd claude-ide-switcher
```

### Step 5: Choose Your IDE Scripts

Open the `scripts` folder and decide which IDEs you want to use:

```powershell
# List available scripts
Get-ChildItem .\scripts\
```

Available scripts:

- `vscode-switcher.ps1` - For Visual Studio Code
- `cursor-switcher.ps1` - For Cursor
- `windsurf-switcher.ps1` - For Windsurf
- `antigravity-switcher.ps1` - For Antigravity (Claude only)
- `antigravity-google-switcher.ps1` - For Antigravity (Claude + Google)

### Step 6: Add Scripts to Your Profile

#### Option A: Manual Copy (Recommended)

1. Open your PowerShell profile:

```powershell
notepad $PROFILE
```

2. Open the script files you want from the `scripts` folder

3. Copy the content from each script file

4. Paste into your `$PROFILE` file

5. Save and close

#### Option B: Automated Install (Advanced)

```powershell
# Example: Install VS Code switcher
Get-Content .\scripts\vscode-switcher.ps1 | Add-Content $PROFILE

# Example: Install all switchers
Get-ChildItem .\scripts\*.ps1 | ForEach-Object {
    Get-Content $_.FullName | Add-Content $PROFILE
    Add-Content $PROFILE "`n# ---`n"
}
```

### Step 7: Reload Your Profile

```powershell
# Reload to make functions available
. $PROFILE
```

### Step 8: Verify Installation

```powershell
# Check if functions are loaded
Get-Command *-personal, *-work*

# You should see output like:
# code-personal
# code-work
# cursor-personal
# cursor-work
# etc.
```

## Configuration

### First Launch Setup

#### For Each IDE - Personal Account

1. Launch with personal command:

```powershell
code-personal
# or cursor-personal, windsurf-personal, antigravity-personal
```

2. When IDE opens, Claude Code will prompt for login
3. Login with your **personal** Claude account
4. Close the IDE

#### For Each IDE - Work Account

1. Launch with work command:

```powershell
code-work
# or cursor-work, windsurf-work, antigravity-work
```

2. When IDE opens, Claude Code will prompt for login
3. Login with your **work** Claude account
4. Close the IDE

#### For Antigravity with Google Account

1. Launch with Google-enabled command:

```powershell
antigravity-work-google
```

2. Login to Claude Code with work account
3. Login to Google with work Google account
4. Both accounts are now isolated from personal

### Directory Structure After Setup

Your home directory will now have these folders:

```
C:\Users\YourName\
├── .claude-personal\              # Personal Claude config
├── .claude-work\                  # Work Claude config
├── .antigravity-work-profile\     # Work Antigravity full profile
├── .cursor-work-profile\          # Work Cursor profile (if using Cursor)
└── .windsurf-work-profile\        # Work Windsurf profile (if using Windsurf)
```

## Verification

### Test Personal Account

```powershell
# Launch with personal
code-personal

# Check in IDE:
# 1. Claude Code should show your personal account
# 2. Settings should be your personal settings
# 3. Extensions should be your personal extensions
```

### Test Work Account

```powershell
# Launch with work
code-work

# Check in IDE:
# 1. Claude Code should show your work account
# 2. Settings should be separate from personal
# 3. Extensions might need to be installed again
```

### Verify Isolation

```powershell
# Launch both in different windows
code-personal C:\PersonalProjects
code-work C:\WorkProjects

# Both should:
# - Show different Claude accounts
# - Have independent settings
# - Not interfere with each other
```

## Troubleshooting

### "Function not recognized"

**Problem**: PowerShell doesn't recognize commands like `code-personal`

**Solution**:

```powershell
# Reload profile
. $PROFILE

# If still not working, check if profile was saved
Get-Content $PROFILE | Select-String "code-personal"
```

### "IDE doesn't launch"

**Problem**: Command runs but IDE doesn't open

**Solution**:

```powershell
# Check if IDE is in PATH
Get-Command code  # or cursor, windsurf, antigravity

# If not found, add to PATH or use full path in profile
# Example:
# C:\Users\YourName\AppData\Local\Programs\Microsoft VS Code\bin\code.exe
```

### "Claude Code shows wrong account"

**Problem**: Launched with `-work` but shows personal account

**Solution**:

```powershell
# 1. Close all IDE instances
# 2. Delete the work config folder
Remove-Item -Recurse -Force "$HOME\.claude-work"

# 3. Launch again and login
code-work
```

### "Permission denied" or "Execution Policy"

**Problem**: PowerShell blocks script execution

**Solution**:

```powershell
# Check current policy
Get-ExecutionPolicy

# Set to RemoteSigned (recommended)
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser

# Or bypass for current session only
Set-ExecutionPolicy Bypass -Scope Process
```

### "Google account not switching in Antigravity"

**Problem**: Using `antigravity-work` but Google account doesn't switch

**Solution**: You need to use `antigravity-work-google` instead. The regular `antigravity-work` only switches Claude account, not Google.

### Profile doesn't persist after reboot

**Problem**: Functions work after setup but disappear after restarting computer

**Solution**: Make sure you saved the profile file. Check:

```powershell
# Verify profile exists and has content
Test-Path $PROFILE
Get-Content $PROFILE
```

## Advanced Configuration

### Custom Config Directories

You can customize where configs are stored:

```powershell
# In your $PROFILE, modify the paths:
function code-work {
    $env:CLAUDE_CONFIG_DIR = "D:\MyCustomPath\.claude-work"
    code $args
    $env:CLAUDE_CONFIG_DIR = $null
}
```

### Creating Aliases for Shorter Commands

```powershell
# Add to your $PROFILE
Set-Alias cp code-personal
Set-Alias cw code-work

# Now you can use:
cp  # instead of code-personal
cw  # instead of code-work
```

### Project-Specific Shortcuts

```powershell
# Add to your $PROFILE
function work-project1 {
    code-work "C:\Work\Project1"
}

function personal-blog {
    code-personal "C:\Personal\MyBlog"
}
```

## Uninstallation

To remove the switcher:

1. Open your profile:

```powershell
notepad $PROFILE
```

2. Delete the function definitions you added

3. Save and close

4. Reload profile:

```powershell
. $PROFILE
```

5. (Optional) Delete config directories:

```powershell
Remove-Item -Recurse "$HOME\.claude-personal"
Remove-Item -Recurse "$HOME\.claude-work"
Remove-Item -Recurse "$HOME\.antigravity-work-profile"
# etc.
```

## Next Steps

- ✅ [Read the main README](../README.md) for usage examples
- ✅ Star the repository if you find it useful
- ✅ Report issues or contribute improvements

---

Need more help? [Open an issue on GitHub](https://github.com/yourusername/claude-ide-switcher/issues)
