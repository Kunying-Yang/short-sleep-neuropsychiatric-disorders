# Descriptive statistics
library(tableone)

vars <- c("age", "sex", "education", "BMI",
          "smoking", "alcohol", "hypertension",
          "diabetes")

factorVars <- c("sex", "education", "smoking",
                "alcohol", "hypertension", "diabetes")

tab <- CreateTableOne(vars = vars,
                      strata = "exposure",
                      data = mydata,
                      factorVars = factorVars)

print(tab, showAllLevels = TRUE, smd = TRUE)
