# Install packages
install.packages("ggplot2")
install.packages("corrplot")
install.packages("caret")
install.packages("randomForest")

# Load libraries
library(ggplot2)
library(corrplot)
library(caret)
library(randomForest)

Employee_data<-read.csv("C:/Users/HP/AppData/Roaming/Microsoft/Windows/Network Shortcuts/Employee_Attrition.csv")

head(Employee_data)
names(Employee_data)

library(ggplot2)

#graphs
ggplot(Employee_data,
       aes(x = Attrition,
           fill = Attrition)) +
  geom_bar() +
  labs(
    title = "Employee Attrition Distribution",
    x = "Attrition",
    y = "Number of Employees"
  ) +
  theme_minimal()


ggplot(Employee_data,
       aes(x = Department,
           fill = Attrition)) +
  geom_bar(position = "fill") +
  labs(
    title = "Attrition Rate by Department",
    y = "Proportion"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 15))

ggplot(Employee_data,
       aes(x = Department,
           fill = Attrition)) +
  geom_bar(position = "fill") +
  labs(
    title = "Attrition Rate by Department",
    y = "Proportion"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 15))

ggplot(Employee_data,
       aes(x = OverTime,
           fill = Attrition)) +
  geom_bar(position = "fill") +
  labs(
    title = "Impact of Overtime on Attrition",
    y = "Proportion"
  ) +
  theme_minimal()

ggplot(Employee_data,
       aes(x = Attrition,
           y = Age,
           fill = Attrition)) +
  geom_boxplot() +
  labs(
    title = "Age vs Attrition",
    x = "Attrition",
    y = "Age"
  ) +
  theme_minimal()


ggplot(Employee_data,
       aes(x = factor(JobSatisfaction),
           fill = Attrition)) +
  geom_bar(position = "fill") +
  labs(
    title = "Job Satisfaction and Employee Attrition",
    x = "Job Satisfaction Level",
    y = "Proportion of Employees"
  ) +
  theme_minimal()

selected_data <- Employee_data[, c(
  "Age",
  "MonthlyIncome",
  "JobSatisfaction",
  "EnvironmentSatisfaction",
  "TotalWorkingYears",
  "YearsAtCompany",
  "YearsInCurrentRole",
  "YearsWithCurrManager",
  "DistanceFromHome"
)]

cor_matrix <- cor(selected_data)

corrplot(
  cor_matrix,
  method = "color",
  type = "upper",
  tl.col = "black",
  tl.cex = 0.9
)

library(caret)
library(randomForest)

Employee_data$Attrition <-
  as.factor(Employee_data$Attrition)

set.seed(123)

trainIndex <- createDataPartition(
  Employee_data$Attrition,
  p = 0.8,
  list = FALSE
)

train <- Employee_data[trainIndex, ]
test <- Employee_data[-trainIndex, ]

rf_model <- randomForest(
  Attrition ~ .,
  data = train,
  ntree = 100
)

print(rf_model)

rf_pred <- predict(
  rf_model,
  test
)

confusionMatrix(
  rf_pred,
  test$Attrition
)

importance_df <- data.frame(
  Feature = rownames(importance(rf_model)),
  Importance = importance(rf_model)[,1]
)

importance_df <- importance_df[
  order(importance_df$Importance, decreasing = TRUE),
]

top15 <- head(importance_df, 15)

library(ggplot2)

ggplot(top15,
       aes(x = reorder(Feature, Importance),
           y = Importance)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Top 15 Important Factors Affecting Attrition",
    x = "Features",
    y = "Importance"
  ) +
  theme_minimal()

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



