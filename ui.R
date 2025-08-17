library(shiny)

shinyUI(fluidPage(
  titlePanel("MPG Regression Explorer - mtcars"),

  sidebarLayout(
    sidebarPanel(
      selectInput("xvar", "Choose a predictor variable:",
                  choices = names(mtcars)[-1], selected = "wt"),
      checkboxInput("showConf", "Show Confidence Interval", TRUE),
      sliderInput("confLevel", "Confidence Level:", min = 0.80, max = 0.99, value = 0.95),
      radioButtons("plotType", "Choose plot type:", choices = c("ggplot2", "plotly")),
      actionButton("update", "Update Plot")
    ),

    mainPanel(
      tabsetPanel(
        tabPanel("Plot", plotOutput("regPlot"), plotlyOutput("regPlotly")),
        tabPanel("Model Summary", verbatimTextOutput("modelSummary")),
        tabPanel("Data Table", tableOutput("dataTable"))
      )
    )
  )
))
