#' @title UI for the optional patient profile module
#'
#' @description
#' Renders the UI for the patient profile module supplied by the `safetyProfile`
#' package. `safetyProfile` is an optional add-on that is not distributed on
#' CRAN; when its namespace is not loaded, this function returns `NULL` and the
#' profile tab is simply absent from the application.
#'
#' Install it with `remotes::install_github("SafetyGraphics/safetyProfile")`,
#' then load it with `library(safetyProfile)` before starting the app.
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
#' `safetyProfile` is an optional add-on that is not distributed on CRAN.
#'
#' Install it with `remotes::install_github("SafetyGraphics/safetyProfile")`.
#'
#' @details
#' This function requires `safetyProfile` and raises an error if it is not
#' installed, exactly as calling `safetyProfile::profile_server()` directly
#' would. `safetyGraphicsServer()` only reaches it when the namespace is
#' loaded, so the application never hits that error. It is reached through
#' `getExportedValue()` rather than `::` so that a package CRAN cannot see is
#' not written into safetyGraphics as a hard reference.
#'
#' @param input Shiny input object
#' @param output  Shiny output object
#' @param session Shiny session object
#' @param params reactive containing mapping and data
#'
#' @return A reactive containing the currently selected participant id.
#'
#' @import datamods
#' @importFrom shinyjs show hide
#' @importFrom shiny renderDataTable
#'
#' @export

profileTab <- function(input, output, session, params) {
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
#' CRAN, so safetyGraphics treats it as strictly optional and gates the profile
#' tab's UI on this check.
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
