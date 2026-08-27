# safetyGraphics v2.2.0 (Upcoming)

This is the first release since v2.1.1 and is the release that returns safetyGraphics to CRAN.

## Back on CRAN

- safetyGraphics was archived from CRAN on 2026-03-25 with the notice "requires archived package 'Tendril'". It never used `Tendril` itself; it was archived because it imports safetyCharts, which did.
- safetyCharts v0.5.0 removes `Tendril`, so no code change was needed here for the archival itself. The changes below are what the resubmission required.
- The version had to move off 2.1.1. CRAN will not accept a version equal to one already in the archive, and 2.1.1 is the version that was archived. Everything listed under "New since the v2.1.1 CRAN release" has been sitting unreleased under that same number.

## New since the v2.1.1 CRAN release

- Optional patient profile tab, backed by the `safetyProfile` package. Clicking a participant id in the header opens the profile; the tab is hidden when `safetyProfile` is not loaded.
- New chart status framework. `getChartStatus()` reports whether a chart has every data mapping it needs, and the charts navigation shows that status in the UI.
- App-level settings support, and `launchBrowser` handling, in `safetyGraphicsApp()`.
- Chart modules refactored to simplify the reactive flow, with chart event listeners added to the widgets.
- `generateMappingList()` now works with `tbl_df`-classed data frames.
- Utility source files renamed with a `util-` prefix.

## Packaging changes for the CRAN resubmission

- `safetyProfile` has been removed from `Suggests`. It is not on CRAN and never has been, so declaring it made the package uncheckable by CRAN. The patient profile tab is unaffected for anyone who has `safetyProfile` installed; it is now reached through `getExportedValue()`, which loads and resolves exactly as `safetyProfile::` did. Install it with `remotes::install_github("SafetyGraphics/safetyProfile")`.
- `profileTabUI()` no longer fails when the `safetyProfile` namespace is loaded but not attached. It previously called `profile_ui()` unqualified, which is only resolvable off the search path, so `loadNamespace("safetyProfile")` without `library()` produced "could not find function".
- `cli` added to `Imports`. `cli::cli_alert_info()` was already being called in `safetyGraphicsServer()` without being declared anywhere.
- `LazyData: true` removed. The package has no `data/` directory, so the field was inert.
- The `config` argument is now documented for `homeTab()`, `safetyGraphicsServer()` and `safetyGraphicsUI()`.
- The `getChartStatus()` example has been fixed. It called `map()`, `distinct()`, `filter()` and others without qualifying them, so it failed whenever it was run outside an interactive session with the tidyverse attached.
- `NAMESPACE` regenerated. The checked-in copy had drifted from the roxygen comments: it imported `set_names` from `purrr` rather than `rlang`, and `map_lgl` rather than `imap`.
- Ten external links in the Technical FAQ vignette updated. Nine now point at the addresses they were redirecting to; the tenth, a d-wise article that no longer exists, points at its Internet Archive snapshot so the citation still resolves to what was cited.
- Every exported function now documents its return value. CRAN asks for this on new submissions, and an archived package is reviewed as one; 32 exported functions had no `\value` section, including everything in the module layer.

# safetyGraphics v2.1.1

Resolves a bug that was causing unexpected data filters on initial load. 

# safetyGraphics v2.1.0

This release focuses on updates the safetyGraphics metadata framework:

- The default metadata table has been migrated to safetyCharts and modularized. In short,`safetyGraphics::meta` is now saved as `safetyCharts::meta_aes`, `safetyCharts::meta_labs` and `safetyCharts::meta_dm`.
- A new `makeMeta` function has been created and integrated in to the default workflow for the Shiny app. `makeMeta` provides a much more flexible framework for creating and storing metadata. See `?makeMeta` and the Cookbook and Chart Configuration vignettes for more details.

# safetyGraphics v2.0.0

Version 2 of {safetyGraphics} is a major update that adds the following features: 

- Added support for multiple data domains 
- Streamlined support for multiple chart types 
- Improved chart export and newly added full-app export
- Single filtering module for all charts
- New "Config" tab summarizing app configuration
- Created new `safetyGraphicsInit()` app with a simple UI that can initialize the app with custom data/charts

For more details, see the fully updated vignettes.

# safetyGraphics v1.1.0

Allows users to preload their own charts and data sets for use in the safetyGraphics Shiny Application. See the "Custom Workflows" Vignette for details and examples. 

# safetyGraphics v1.0.0

The first production release of safetyGraphics includes many improvements including the addition of 5 new interactive graphics and an embedded help page with a detailed clinical workflow for using the tool. 

# safetyGraphics v0.7.3

Initial CRAN release for safetyGraphics. The safetyGraphics package provides framework for evaluation of clinical trial safety. Users can interactively explore their data using the 'Shiny' application or create standalone 'htmlwidget' charts. Interactive charts are built using 'd3.js' and 'webcharts.js' 'JavaScript' libraries.

See the [GitHub release tracker](https://github.com/safetyGraphics/safetyGraphics/releases) for additional release documentation and links to issues. 