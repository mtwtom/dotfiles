# Bootstrap for a new Windows PC: scoop -> git, chezmoi -> clone dotfiles -> chezmoi apply.
# The CLI tools themselves are installed by chezmoi apply (home/.chezmoiscripts).
#
#   irm https://raw.githubusercontent.com/mtwtom/dotfiles/main/install.ps1 | iex
#
# Run as a normal user (scoop refuses to install as administrator by default).
# Keep this file ASCII-only: Windows PowerShell 5.1 reads BOM-less files as the ANSI code page.
$ErrorActionPreference = 'Stop'

$repo = 'https://github.com/mtwtom/dotfiles.git'
$dotfiles = Join-Path $HOME 'ghq\github.com\mtwtom\dotfiles'

function Test-Command($name) {
    [bool](Get-Command $name -ErrorAction SilentlyContinue)
}

# 1. Execution policy (scoop needs RemoteSigned or looser).
if ((Get-ExecutionPolicy) -in 'Restricted', 'AllSigned', 'Undefined') {
    Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
}

# 2. scoop
if (-not (Test-Command scoop)) {
    Write-Host '==> Installing scoop'
    Invoke-RestMethod https://get.scoop.sh | Invoke-Expression
}

# 3. git and chezmoi from scoop (even if another git, e.g. from winget, is on PATH).
$installed = @(scoop list 6>$null | ForEach-Object { $_.Name })
$bootstrap = @('git', 'chezmoi' | Where-Object { $_ -notin $installed })
if ($bootstrap.Count -gt 0) {
    Write-Host "==> Installing $($bootstrap -join ', ')"
    scoop install @bootstrap
}

# 4. Symlinks: chezmoi uses mode = "symlink", which needs Developer Mode for a normal user.
$devMode = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock' -ErrorAction SilentlyContinue).AllowDevelopmentWithoutDevLicense
if ($devMode -ne 1) {
    Write-Warning 'Developer Mode is off, so chezmoi cannot create symlinks.'
    Write-Warning 'Turn it on (Settings > System > For developers) and run this script again.'
    exit 1
}

# 5. Clone (the location is fixed by home/.chezmoi.toml.tmpl).
if (-not (Test-Path $dotfiles)) {
    Write-Host "==> Cloning $repo"
    git clone $repo $dotfiles
}

# 6. Generate the config, install packages and deploy the files.
Write-Host '==> chezmoi init --apply'
chezmoi init --apply --source $dotfiles
