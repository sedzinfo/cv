# TODO

- The phone link in `cv.xlsx` starts with `tel:0030`. Phones and apps expect the form with `+`
  (`tel:+30...`), which the old CV used. The workflow renders the PDFs from `cv.xlsx` on push.
- **The new email address in the release**: the PDFs of release v2026.11 give the old address
  (`cv_v0.pdf` in the link of "email"). The workflow rendered new ones with the new address in
  f09c629 (2026-12-17): after `git pull`, upload them, or make a new release:
  `gh release upload v2026.11 cv_v0.pdf cv_v1.pdf cv_v2.pdf --clobber`.
