# install_cv_dependencies.ps1
# Installs what render_cv.ps1 needs on Windows, when it is missing: R, Pandoc and MiKTeX (with
# winget), the R packages and the Roboto font. It can be run again at any time: what is there
# stays, apart from a Pandoc older than the workflow's, which is updated.
# An installer may ask for administrator approval.
. "$PSScriptRoot\find_rscript.ps1"

# the version of Pandoc in .github/workflows/render-cv.yml
$pandocNeeded = [version]'3.10'

# installs or updates a program with winget. A new program is on the PATH of new windows only:
# this one gets it too
function Install-Program([string]$package) {
  if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "winget is needed to install ${package}: get 'App Installer' from the Microsoft Store"
    return
  }
  Write-Host "Installing $package with winget ..."
  winget install --id $package --exact --source winget --silent --accept-package-agreements --accept-source-agreements
  foreach ($scope in 'Machine', 'User') {
    $env:Path += ';' + [Environment]::GetEnvironmentVariable('Path', $scope)
  }
}

# the version of Pandoc, 0.0 when it is missing
function Get-PandocVersion {
  if (-not (Get-Command pandoc -ErrorAction SilentlyContinue)) { return [version]'0.0' }
  return [version]((pandoc --version | Select-Object -First 1) -replace '^\S+\s+', '')
}

# Programs
if (-not (Find-Rscript)) { Install-Program 'RProject.R' }
if ((Get-PandocVersion) -lt $pandocNeeded) { Install-Program 'JohnMacFarlane.Pandoc' }
if (-not (Get-Command lualatex -ErrorAction SilentlyContinue)) { Install-Program 'MiKTeX.MiKTeX' }

# R packages, in the user's library: the one in Program Files needs administrator rights
$rPackages = $false
$rscript = Find-Rscript
if ($rscript) {
  $code = @(
    "needed <- c('rmarkdown', 'knitr', 'openxlsx')"
    "is_there <- function(x) vapply(x, requireNamespace, logical(1), quietly = TRUE)"
    "missing <- needed[!is_there(needed)]"
    "lib <- Sys.getenv('R_LIBS_USER')"
    "if (length(missing)) dir.create(lib, recursive = TRUE, showWarnings = FALSE)"
    "if (length(missing)) .libPaths(c(lib, .libPaths()))"
    "if (length(missing)) install.packages(missing, lib = lib, repos = 'https://cloud.r-project.org')"
    "if (!all(is_there(needed))) q(status = 1)"
  ) -join '; '
  & $rscript -e $code
  $rPackages = $LASTEXITCODE -eq 0
}

# MiKTeX installs missing LaTeX packages by itself while it renders, once it is allowed to. The font
# is not among them, because the CVs ask for it by its name
$roboto = $false
if (Get-Command miktex -ErrorAction SilentlyContinue) {
  initexmf '--set-config-value=[MPM]AutoInstall=1'
  miktex packages require roboto
  $roboto = [bool](kpsewhich Roboto-Regular.otf)
}

# Summary
$checks = [ordered]@{
  'R'                          = [bool]$rscript
  'R packages'                 = $rPackages
  "Pandoc $pandocNeeded or newer" = (Get-PandocVersion) -ge $pandocNeeded
  'LuaLaTeX'                   = [bool](Get-Command lualatex -ErrorAction SilentlyContinue)
  'Roboto font'                = $roboto
}
Write-Host ''
foreach ($name in $checks.Keys) {
  Write-Host ('{0,-22} {1}' -f $name, $(if ($checks[$name]) { 'ok' } else { 'MISSING' }))
}
Pause
if ($checks.Values -contains $false) { exit 1 }
