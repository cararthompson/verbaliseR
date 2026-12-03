
## R CMD check results

0 errors | 0 warnings | 1 note

* This is a new maintainer email address. The maintainer's email has changed
  from cara.r.thompson@gmail.com to packages@cararthompson.com. Both addresses
  belong to the same person; I will confirm the change from the old address.

## Test environments

* local macOS, R release
* win-builder (R-devel)
* GitHub Actions (macOS, Windows, Ubuntu)

## Changes in this version

This release refactors the package. Some outputs change: `num_to_text()` now
always returns text, negative numbers are written with "minus", and
`prettify_date()` now errors on strings that aren't written as YYYY-MM-DD or
YYYY/MM/DD.

## Reverse dependencies

There are currently no reverse dependencies for this package.