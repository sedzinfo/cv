#!/bin/bash
# install_cv_dependencies.sh
# Installs R, the R packages, LaTeX (TeX Live), Pandoc, and the fonts on Debian/Ubuntu Linux
set -e

# Update package lists
sudo apt update

# Install R
sudo apt install -y r-base

# Install the R packages, ready-made: install.packages() would compile them
sudo apt install -y r-cran-rmarkdown r-cran-openxlsx r-cran-knitr

# Install Pandoc
sudo apt install -y pandoc

# Install TeX Live (full for maximum compatibility)
sudo apt install -y texlive-full

# Install fonts for Greek/Unicode support
sudo apt install -y fonts-dejavu fonts-freefont-ttf

# Install the Roboto font: the CVs don't render without it
sudo apt install -y fonts-roboto

echo "All dependencies installed. You may need to restart your R session."
