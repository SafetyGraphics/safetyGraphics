#' Server for core safetyGraphics app including Home, Mapping, Filter, Charts and Settings modules.  
#'
#' This function returns a server function suitable for use in shiny::runApp()
#' 
#' @param input Shiny input object
#' @param output Shiny output object
#' @param session Shiny session object
#' @param meta data frame containing the metadata for use in the app.
#' @param domainData named list of data.frames to be loaded in to the app.
#' @param mapping current mapping
#' @param charts list of charts to include in the app
#' @param filterDomain domain used for the data/filter tab. Demographics ("`dm`") is used by default. Using a domain that is not one record per participant is not recommended. 
#' @param config named list of app configuration options as returned by \code{app_startup()}, passed through to the modules that need it.
#' 
#'
#' @return No return value. Called for its side effect of starting the application's
#'   home, mapping, filter, chart and settings modules.
#' @import shiny
#' @import dplyr
#' @importFrom purrr map
#' @importFrom shinyjs html toggleClass
#' 
#' @export

safetyGraphicsServer <- function(input, output, session,
    meta,
    mapping,
    domainData,
    charts,
    filterDomain,
    config
) {
    #--- Home tab ---#
    callModule(
        homeTab,
        "home",
        config
    )

    #--- Mapping tab ---#
    current_mapping<-callModule(
        mappingTab,
        "mapping",
        meta,
        domainData
    )

    #--- Filter tab ---#
    filtered_data<-callModule(
        filterTab, 
        "filter", 
        domainData=domainData, 
        filterDomain=filterDomain, 
        current_mapping=current_mapping
    )

    #--- Profile tab ---#
    if(isNamespaceLoaded("safetyProfile")){
        callModule(
            profileTab, 
            "profile", 
            params = reactive({
                list(
                    data=filtered_data(), 
                    settings=safetyGraphics::generateMappingList(current_mapping())
                )
            })
        )

        observeEvent(input$participants_selected, {
            cli::cli_alert_info('Selected participant ID: {input$participants_selected}')

            # Update selected participant.
            updateSelectizeInput(
                session,
                inputId = 'profile-profile-id-idSelect',
                selected = input$participants_selected
            )
        })
    } else {
        shinyjs::hide(selector = paste0(".navbar li a[data-value='profile']"))
        shinyjs::hide(selector = paste0(".navbar #pt-header"))
    }
    
    #--- Charts tab ---# 
    charts %>% purrr::walk(
        ~callModule(
            module=chartsNav,
            id=.x$name,
            chart=.x,
            data=filtered_data,
            mapping=current_mapping 
        )
    )

    #--- Settings tab ---#
    callModule(
        settingsTab,
        "settings",
        domains = domainData,
        metadata=meta,
        mapping=current_mapping,
        charts = charts
    )
}

