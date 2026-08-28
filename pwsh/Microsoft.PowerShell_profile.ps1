# Env
$env:DOTFILES = Join-Path $([Environment]::GetFolderPath('UserProfile')) "Projects" "dotfiles"

# Autocompletion
Set-PSReadlineKeyHandler -Key Tab -Function MenuComplete
Set-PSReadLineOption -ShowToolTips
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -HistorySearchCursorMovesToEnd
Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward

Import-Module -Name Terminal-Icons

# Aliases
function Get-AllChildItem() {
    Get-ChildItem @args -Force
}

Set-Alias -Name ll -Value Get-AllChildItem

oh-my-posh init pwsh --config $($(Join-Path $env:DOTFILES $(Join-Path "pwsh" "spaceship.omp.json"))) | Invoke-Expression

