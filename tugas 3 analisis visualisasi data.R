# ==================================================================#
# ************ TUGAS 3 ANALISIS VISUALISASI DATA ****************
# Nama            : Roy Andayana
# NIM             : 054713381
# Semester        : 4
# Program Studi   : Sistem Informasi
# Matakuliah      : Analisis dan Visualisasi Data
# Kelas           : STSI4204.96
# Tutor           : Dr. Faradillah, S.Si., M.Kom
# ==================================================================#

getwd()
setwd("C:/R/tuga3-analisis-visualisasi-data")
getwd()



library(shiny)
library(plotly)
library(dplyr)
library(readxl)
library(ggplot2)



cuaca <- read_excel("C:/R/tuga3-analisis-visualisasi-data/weather.xlsx"
)

# TRANSFORMASI DATA 
# hapus data kosong
cuaca <- na.omit(cuaca)

# ubah karakter menjadi faktor
cuaca <- mutate_if(cuaca, is.character, as.factor)

# ubah integer menjadi numeric
cuaca <- mutate_if(cuaca, is.integer, as.numeric)

# struktur data
str(cuaca)

#---------------------------------------------------
# UI aplikasi Shiny.

ui <- fluidPage(
  
  titlePanel("Visualisasi Data Cuaca Interaktif"),
  
  sidebarLayout(
      sidebarPanel(
        selectInput(
        "xvar",
        "Pilih Variabel X:",
        choices = names(cuaca)
      ),
      
      selectInput(
        "yvar",
        "Pilih Variabel Y:",
        choices = names(cuaca)
      ),
      
      selectInput(
        "plotType",
        "Pilih Jenis Plot:",
        choices = c(
          "Scatter Plot",
          "Line Plot",
          "Bar Plot",
          "Tabel Data"
        )
      )
    ),
    
    mainPanel(
        conditionalPanel(
        condition = "input.plotType != 'Tabel Data'",
        plotlyOutput("plot")
      ),
      
      conditionalPanel(
        condition = "input.plotType == 'Tabel Data'",
        tableOutput("table")
      )
    )
  )
)


# SERVER shiny
server <- function(input, output) {
    output$plot <- renderPlotly({
        x <- cuaca[[input$xvar]]
    y <- cuaca[[input$yvar]]
    
# Scatter Plot 
    if(input$plotType == "Scatter Plot") {
      plot_ly(
        x = x,
        y = y,
        type = "scatter",
        mode = "markers",
        marker = list(
          size = 10,
          opacity = 0.7
        )
      ) %>%
        layout(
          title = "Scatter Plot",
          xaxis = list(title = input$xvar),
          yaxis = list(title = input$yvar)
        )
    }
    
# Line Plot 
    else if(input$plotType == "Line Plot") {
      plot_ly(
        x = x,
        y = y,
        type = "scatter",
        mode = "lines"
      ) %>%
        layout(
          title = "Line Plot",
          xaxis = list(title = input$xvar),
          yaxis = list(title = input$yvar)
        )
    }
    
#  Bar Plot 
    else if(input$plotType == "Bar Plot") {
      plot_ly(
        x = x,
        y = y,
        type = "bar"
      ) %>%
        layout(
          title = "Bar Plot",
          xaxis = list(title = input$xvar),
          yaxis = list(title = input$yvar)
        )
    }
  })
  
  # TABEL DATA
  output$table <- renderTable({
    cuaca
  })
}

# MENJALANKAN APLIKASI 
shinyApp(ui = ui, server = server)