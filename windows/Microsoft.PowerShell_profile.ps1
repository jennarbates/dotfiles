# PowerShell 7 profile: the Windows counterpart of the Mac's .zshrc, with a DOS look.

# DOS-style prompt, configured in ~/.config/starship.toml
Invoke-Expression (&starship init powershell)

# zoxide: `z <name>` jumps to frequent folders
Invoke-Expression (& { (zoxide init powershell | Out-String) })

# Grey suggestions from your history as you type, shown as a list
Set-PSReadLineOption -PredictionSource History -PredictionViewStyle ListView

# bat uses the terminal's own 16 colors, so it matches the DOS palette
$env:BAT_THEME = 'ansi'

# Make cat run bat. PowerShell's built-in cat alias has to go first.
Remove-Item Alias:cat -Force
function cat { bat @args }

# eza file listing. No --icons: the PC fonts have no Nerd Font icons.
function ll { eza -la --git @args }

# Yazi needs the `file` tool to detect file types; Git for Windows ships one.
# git.exe lives in <Git>\cmd, and file.exe in <Git>\usr\bin.
$env:YAZI_FILE_ONE = Join-Path (Split-Path (Split-Path (Get-Command git).Source)) 'usr\bin\file.exe'

# y: run yazi and stay in the folder you were looking at when you quit.
# Copied from the yazi docs (Quick Start, shell wrapper for PowerShell).
function y {
    $tmp = (New-TemporaryFile).FullName
    yazi $args --cwd-file="$tmp"
    $cwd = Get-Content -Path $tmp -Encoding UTF8
    if (-not [String]::IsNullOrEmpty($cwd) -and $cwd -ne $PWD.Path) {
        Set-Location -LiteralPath (Resolve-Path -LiteralPath $cwd).Path
    }
    Remove-Item -Path $tmp
}
