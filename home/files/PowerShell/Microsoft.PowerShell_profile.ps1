function shgw { ssh home-gw.leyux.org }
function spgw { ssh praxis-gw.leyux.org }
function sdoc { ssh cleygraf@docker.wn.leyux.de }
Set-Alias ll Get-ChildItem
Set-Alias k kubectl.exe
Import-Module -Name Terminal-Icons
oh-my-posh --init --shell pwsh --config ~\OneDrive\Dokumente\PowerShell\ohmyposh.json | Invoke-Expression
# Import the Chocolatey Profile that contains the necessary code to enable
# tab-completions to function for `choco`.
# Be aware that if you are missing these lines from your profile, tab completion
# for `choco` will not function.
# See https://ch0.co/tab-completion for details.
$ChocolateyProfile = "$env:ChocolateyInstall\helpers\chocolateyProfile.psm1"
if (Test-Path($ChocolateyProfile)) {
  Import-Module "$ChocolateyProfile"
}
Import-Module -Name Terminal-Icons
