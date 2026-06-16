# Employee Attrition Analysis and HR Dashboard

## Project Overview

Employee attrition is a major challenge for organizations as it affects productivity, recruitment costs, and workforce stability. This project analyzes employee attrition patterns using the IBM HR Analytics dataset and develops a machine learning model to identify factors that contribute to employee turnover.

An interactive HR dashboard was also built using R Shiny to help organizations monitor key workforce metrics and attrition trends.

---

## Objectives

- Analyze employee attrition patterns.
- Identify factors influencing employee turnover.
- Build a machine learning model to predict attrition.
- Create an interactive HR dashboard for decision-making.
- Generate actionable insights for employee retention strategies.

---

## Dataset

**Dataset:** IBM HR Analytics Employee Attrition Dataset

### Target Variable
- Attrition
  - Yes = Employee Left
  - No = Employee Stayed

### Features Used
- Age
- Monthly Income
- Job Satisfaction
- Environment Satisfaction
- Overtime
- Department
- Distance From Home
- Total Working Years
- Years At Company
- Years With Current Manager
- And other employee-related attributes

---

## Technologies Used

- R Programming
- RStudio
- ggplot2
- dplyr
- caret
- randomForest
- corrplot
- Shiny

---

## Exploratory Data Analysis

The following analyses were performed:

- Employee Attrition Distribution
- Overtime vs Attrition
- Job Satisfaction vs Attrition
- Department-wise Attrition
- Monthly Income Analysis
- Correlation Analysis
- Feature Importance Analysis

---

## Machine Learning Model

### Random Forest Classifier

The dataset was split into:

- Training Data: 80%
- Testing Data: 20%

Random Forest was used to predict employee attrition based on employee demographics, work conditions, and compensation factors.

---

## Model Performance

| Metric | Value |
|----------|----------|
| Accuracy | 85.3% |
| Sensitivity | 98.4% |
| Specificity | 17.0% |
| Balanced Accuracy | 57.7% |

---

## Key Findings

- Monthly Income was one of the most influential factors affecting attrition.
- Employees working overtime were more likely to leave the organization.
- Job Satisfaction showed a strong relationship with employee retention.
- Employees with longer tenure generally demonstrated lower attrition rates.
- Age and Total Working Years significantly influenced attrition behavior.

---

## HR Dashboard

A Shiny dashboard was developed to monitor:

### KPIs
- Total Employees
- Employees Left
- Attrition Rate
- Average Monthly Income

### Visualizations
- Employee Attrition Distribution
- Overtime vs Attrition
- Job Satisfaction vs Attrition
- Department-wise Attrition

### Dashboard Preview

![Dashboard](outputs/dashboard.png)

---

## Project Structure

```text
Employee-Attrition-Analysis
│
├── app.R
├── README.md
│
├── data
│   └── Employee_Attrition.csv
│
├── scripts
│   └── employee_attrition_analysis.R
│
└── outputs
    ├── attrition_distribution.png
    ├── overtime_attrition.png
    ├── jobsatisfaction_attrition.png
    ├── feature_importance.png
    ├── dashboard.png
```

---

## Business Impact

The findings from this project can help HR teams:

- Identify employees at risk of leaving.
- Improve employee retention strategies.
- Monitor workforce trends through dashboards.
- Support data-driven HR decision making.

---

## Conclusion

This project demonstrates how machine learning and data visualization can be used to analyze employee attrition and support workforce management. The HR dashboard provides an accessible way for stakeholders to monitor employee trends and make informed decisions.

---

## Author

**Hanfiya Tabassum**  
B.Sc. Data Science