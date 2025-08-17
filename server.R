library(shiny)
library(ggplot2)
library(plotly)

shinyServer(function(input, output, session) {

  modelData <- reactive({
    input$update
    isolate({
      formula <- as.formula(paste("mpg ~", input$xvar))
      lm(formula, data = mtcars)
    })
  })

  output$regPlot <- renderPlot({
    req(input$plotType == "ggplot2")
    fit <- modelData()
    conf <- input$confLevel
    show_ci <- input$showConf

    ggplot(mtcars, aes_string(x = input$xvar, y = "mpg")) +
      geom_point() +
      geom_smooth(method = "lm", se = show_ci, level = conf) +
      labs(title = paste("Regression of mpg on", input$xvar),
           subtitle = paste0("Confidence Level: ", round(conf * 100), "%"))
  })

  output$regPlotly <- renderPlotly({
    req(input$plotType == "plotly")
    fit <- modelData()
    pred <- predict(fit, interval = if (input$showConf) "confidence" else "none", level = input$confLevel)
    plot_ly(x = mtcars[[input$xvar]], y = mtcars$mpg, type = 'scatter', mode = 'markers') %>%
      layout(title = paste("Interactive Plotly: mpg vs", input$xvar),
             xaxis = list(title = input$xvar),
             yaxis = list(title = "mpg"))
  })

  output$modelSummary <- renderPrint({
    summary(modelData())
  })

  output$dataTable <- renderTable({
    mtcars
  })
})
