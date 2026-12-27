# TODO

- **The PDFs of release v2026.11** give the old email address (`cv_v0.pdf` in the link of "email")
  and a phone link that starts with `tel:0030`. Once the new `cv.xlsx` is pushed, wait for the
  workflow to render the PDFs and `git pull`. Then upload them, or make a new release:
  `gh release upload v2026.11 cv_v0.pdf cv_v1.pdf cv_v2.pdf --clobber`.
- `install_cv_dependencies.sh` doesn't install the R packages (`rmarkdown`, `openxlsx`, `knitr`),
  as `install_cv_dependencies.ps1` does.
