#' @title UI for the settings tab
#'
#' @param id module ID
#'  
#'
#' @return A `shiny::tabsetPanel()` containing the four settings panels.
#' @export

settingsTabUI <- function(id){
  ns <- NS(id)
  tabsetPanel(
    tabPanel(title = "Mapping", icon=icon("map"), settingsMappingUI(ns("metaSettings"))),
    tabPanel(title = "Charts", icon=icon("chart-line"), settingsChartsUI(ns("chartSettings"))),
    tabPanel(title = "Data", icon=icon("table"), settingsDataUI(ns("dataSettings"))),
    tabPanel(title = "Code", icon=icon("code"), settingsCodeUI(ns("codeSettings"))),
    type="pills" 
  )
}


#' @title Server for the setting page
#'
#' @param input Shiny input object
#' @param output  Shiny output object
#' @param session Shiny session object
#' @param domains domains
#' @param metadata metadata
#' @param mapping mapping
#' @param charts charts
#' 
#'
#' @return No return value. Called for its side effect of starting the mapping,
#'   data, chart and code settings modules.
#' @export

settingsTab <- function(input, output, session, domains, metadata, mapping, charts){
  callModule(settingsCode, "codeSettings",  mapping=mapping, charts=charts, domainData=domains)
  callModule(settingsData, "dataSettings", domains = domains)
  callModule(settingsMapping, "metaSettings", metadata=metadata, mapping=mapping)
  callModule(settingsCharts, "chartSettings", charts = charts)
}