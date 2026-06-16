install.packages("shiny")

library(shiny)
library(ggplot2)
library(dplyr)

Employee_data <- read.csv("C:/Users/HP/AppData/Roaming/Microsoft/Windows/Network Shortcuts/Employee_Attrition.csv")

ui <- fluidPage(
  
  titlePanel("Employee Attrition Dashboard"),
  
  fluidRow(
    column(3,
           wellPanel(
             h3("Total Employees"),
             h2(nrow(Employee_data))
           )
    ),
    
    column(3,
           wellPanel(
             h3("Employees Left"),
             h2(sum(Employee_data$Attrition == "Yes"))
           )
    ),
    
    column(3,
           wellPanel(
             h3("Attrition Rate"),
             h2(
               paste0(
                 round(
                   mean(Employee_data$Attrition=="Yes")*100,
                   1
                 ),
                 "%"
               )
             )
           )
    ),
    
    column(3,
           wellPanel(
             h3("Avg Monthly Income"),
             h2(
               round(
                 mean(Employee_data$MonthlyIncome)
               )
             )
           )
    )
  ),
  
  fluidRow(
    column(6,
           plotOutput("attritionPlot")
    ),
    
    column(6,
           plotOutput("overtimePlot")
    )
  ),
  
  fluidRow(
    column(6,
           plotOutput("jobPlot")
    ),
    
    column(6,
           plotOutput("deptPlot")
    )
  ),
  fluidRow(
    column(12,
           plotOutput("incomePlot")
    )
  )
)

server <- function(input, output) {
  
  output$attritionPlot <- renderPlot({
    ggplot(Employee_data,
           aes(x = Attrition,
               fill = Attrition)) +
      geom_bar() +
      theme_minimal() +
      labs(title = "Employee Attrition Distribution")
  })
  
  output$overtimePlot <- renderPlot({
    ggplot(Employee_data,
           aes(x = OverTime,
               fill = Attrition)) +
      geom_bar(position = "fill") +
      theme_minimal() +
      labs(title = "Overtime vs Attrition")
  })
  
  output$jobPlot <- renderPlot({
    ggplot(Employee_data,
           aes(x = factor(JobSatisfaction),
               fill = Attrition)) +
      geom_bar(position = "fill") +
      theme_minimal() +
      labs(title = "Job Satisfaction vs Attrition")
  })
  
  output$deptPlot <- renderPlot({
    ggplot(Employee_data,
           aes(x = Department,
               fill = Attrition)) +
      geom_bar(position = "fill") +
      theme_minimal() +
      labs(title = "Department-wise Attrition")
  })
  output$incomePlot <- renderPlot({
    Employee_data %>%
      group_by(Attrition) %>%
      summarise(AvgIncome = mean(MonthlyIncome)) %>%
      ggplot(aes(x = Attrition,
                 y = AvgIncome,
                 fill = Attrition)) +
      geom_col() +
      geom_text(aes(label = round(AvgIncome)),
                vjust = -0.5) +
      theme_minimal() +
      labs(title = "Average Monthly Income by Attrition")
  })
}

shinyApp(ui, server)



