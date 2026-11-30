library(readr)

library(ggplot2)
data <- read_csv("data.csv")
dim(data)
names(data)
summary(data)

# descriptive summary for table 1
summary(data$length)
mean(data$length)
sd(data$length)
min(data$length)
max(data$length)



# descriptive summary
summary(data$tiktok)

linear_relationship <- lm(length ~ as.factor(tiktok), data=data)
summary(linear_relationship)

# BOX PLOT
ggplot(data, aes(x = as.factor(tiktok), y = length)) +
  geom_boxplot() +
  labs(title = "Box Plot of Song Length",
       x = "tiktok",
       y = "Length") +
  theme_minimal()
