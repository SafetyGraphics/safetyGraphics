## Resubmission of an archived package

safetyGraphics was archived on CRAN on 2026-03-25 because it required the archived package 'Tendril'. It has never used 'Tendril' directly; it was archived because it imports 'safetyCharts', which did.

<!-- DO NOT SUBMIT UNTIL THE NEXT PARAGRAPH IS TRUE. safetyCharts must be
     ACCEPTED to CRAN first, not merely submitted. Fill in the date, delete
     this comment, then submit. -->

'safetyCharts' <VERSION>, which removes 'Tendril', was accepted to CRAN on
<DATE>. Every dependency of safetyGraphics is now available from CRAN.

The version is 2.2.0. The last version on CRAN was 2.1.1, so the version had to be increased. This release also carries the work that accumulated between the 2.1.1 release and the archival; see NEWS.md.

`R CMD check --as-cran` reports "New submission" and "Package was archived on CRAN" in the incoming feasibility check. Both are expected for the resubmission of an archived package, and the reason for the archival is resolved as described above.

One URL in the Technical FAQ vignette is reported as possibly invalid:

* https://www.hhs.gov/ohrp/sites/default/files/report-privacy-and-health-10-31-19.pdf returns 403 Forbidden. The server rejects automated requests, including from a client sending a full browser user-agent; the link is not dead. The other URLs previously flagged as moved have been updated to their current addresses.

## Test environments

* local macOS 14.6.1 (aarch64), R 4.3.3

## R CMD check results

<!-- Replace this block with the result of the final pre-submission check, run on
     the exact tarball being uploaded, using the current R-devel. -->

## Downstream dependencies

None on CRAN.
