# Change to the script's directory
Set-Location -Path $PSScriptRoot
. "$PSScriptRoot\find_rscript.ps1"
$rscript = Find-Rscript
if (-not $rscript) {
  Write-Host 'R is needed: run install_cv_dependencies.ps1 first'
  Pause
  exit 1
}
# Render the Rmd file
& $rscript -e "rmarkdown::render('cv_v0.Rmd')"
& $rscript -e "rmarkdown::render('cv_v1.Rmd')"
& $rscript -e "rmarkdown::render('cv_v2.Rmd')"
Pause
