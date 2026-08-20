#' @title UI for the optional patient profile module
#'
#' @description
#' Renders the UI for the patient profile module supplied by the `safetyProfile`
#' package. `safetyProfile` is an optional add-on that is not distributed on
#' CRAN; when it is not loaded, this function returns `NULL` and the profile
#' tab is simply absent from the application.
#'
#' Install it with `remotes::install_github("SafetyGraphics/safetyProfile")`,
#' then attach it with `library(safetyProfile)` before starting the app.
#'
#' @param id module id
#'
#' @return The profile module UI when `safetyProfile` is available, otherwise
#'   `NULL`.
#'
#' @export

profileTabUI <- function(id){
    ns <- NS(id)

    if (!has_safety_profile()) {
        return(NULL)
    }

    profile_ui <- getExportedValue("safetyProfile", "profile_ui")

    return(profile_ui(ns("profile")))
}


#' @title Server for the optional patient profile module
#'
#' @description
#' Starts the patient profile module supplied by the `safetyProfile` package.
#' `safetyProfile` is an optional add-on that is not distributed on CRAN; when
#' it is not loaded this function returns `NULL` without starting a module,
#' matching `profileTabUI()`, which renders nothing in that case.
#'
#' Install it with `remotes::install_github("SafetyGraphics/safetyProfile")`,
#' then attach it with `library(safetyProfile)` before starting the app.
#'
#' @param input Shiny input object
#' @param output  Shiny output object
#' @param session Shiny session object
#' @param params reactive containing mapping and data
#'
#' @return A reactive containing the currently selected participant id, or
#'   `NULL` when `safetyProfile` is not loaded.
#'
#' @import datamods
#' @importFrom shinyjs show hide
#' @importFrom shiny renderDataTable
#'
#' @export

profileTab <- function(input, output, session, params) {
    if (!has_safety_profile()) {
        return(NULL)
    }

    profile_server <- getExportedValue("safetyProfile", "profile_server")

    id <- profile_server(
        "profile",
        params
    )

    observe({
        shinyjs::html(
            "pt-header",
            id(),
            asis=TRUE
        )

        shinyjs::toggleClass(
            selector = "#pt-header",
            class = "active",
            condition = !is.null(id())
        )
    })

    return(id)
}


#' Is the optional safetyProfile package available?
#'
#' @description
#' `safetyProfile` supplies the patient profile module. It is not distributed on
#' CRAN, so safetyGraphics treats it as strictly optional and every use of it is
#' routed through this check.
#'
#' Matches the test used for the other optional packages in this application
#' (`listviewer`, `shinybusy`, `shinyWidgets`): the feature appears once the
#' user has attached the package, not merely installed it.
#'
#' @return `TRUE` when the `safetyProfile` namespace is loaded, otherwise
#'   `FALSE`.
#'
#' @keywords internal
#' @noRd

has_safety_profile <- function() {
    isNamespaceLoaded("safetyProfile")
}
