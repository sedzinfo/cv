# TODO

- The phone link in `cv.xlsx` starts with `tel:0030`. Phones and apps expect the form with `+`
  (`tel:+30...`), which the old CV used. The workflow renders the PDFs from `cv.xlsx` on push.
- **The new email address** (2026-12-17): `cv.xlsx` gives it, but the `.tex` files, the PDFs and
  the screenshots give the old one until the workflow renders them after the push. Then upload
  the three new PDFs to release v2026.11, whose copies give the old address too (`cv_v0.pdf` in
  the link of "email"), or make a new release:
  `gh release upload v2026.11 cv_v0.pdf cv_v1.pdf cv_v2.pdf --clobber`.
