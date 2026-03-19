#' ---
#' title: Time Series Coursework 1
#' author: Isabelle Thomas
#' date: 18/03/24
#' ---


#1.1 Meta's Prophet Forecasting system

install.packages("prophet")
library(prophet)
install.packages("zoo")
library(zoo)

read.csv("Data/Amazon-data.csv")
amazon_data = read.csv("Data/Amazon-data.csv")

head(amazon_data)
str(amazon_data)
summary(amazon_data)
names(amazon_data)

amazon_dataframe=data.frame(
    ds = as.Date(amazon_data$date),
    y  = amazon_data$close
)


store=prophet(amazon_dataframe)

future_predictions=make_future_dataframe(store, 30)

prediction=predict(store, future_predictions)

plot(store, prediction)




# Comparison forecast -  Amazon data 2020
read.csv("Data/Amazon_data_2020.csv")
amazon_data_2020 = read.csv("Data/Amazon_data_2020.csv")

head(amazon_data_2020)
str(amazon_data_2020)
summary(amazon_data_2020)
names(amazon_data_2020)

amazon_dataframe_2020=data.frame(
    ds = as.Date(amazon_data_2020$date),
    y  = amazon_data_2020$close
)


store=prophet(amazon_dataframe_2020)

future_predictions=make_future_dataframe(store, 30)

prediction=predict(store, future_predictions)

plot(store, prediction)


