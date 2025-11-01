# Autocompletion
Set-PSReadlineKeyHandler -Key Tab -Function MenuComplete
Set-PSReadLineOption -ShowToolTips
Set-PSReadLineOption -PredictionSource History
# Aliases
function Get-AllChildItem() {
  Get-ChildItem -Force
}

Set-Alias -Name ll -Value Get-AllChildItem

# Import the Chocolatey Profile that contains the necessary code to enable
# tab-completions to function for `choco`.
# Be aware that if you are missing these lines from your profile, tab completion
# for `choco` will not function.
# See https://ch0.co/tab-completion for details.
$ChocolateyProfile = "$env:ChocolateyInstall\helpers\chocolateyProfile.psm1"
if (Test-Path($ChocolateyProfile)) {
  Import-Module "$ChocolateyProfile"
}
