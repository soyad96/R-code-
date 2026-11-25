library(tidyverse)
library(corrplot)
library(ggplot2)
mtcars

hist(
  mtcars$mpg,
  main="Distribution of MPG ",
  xlab="Miles per  hour ",
  col="yellow",
  border="black"
  
  ) #### the base r function not package 
ggplot(mtcars, aes(x =as.factor(cyl),y=mpg, fill=as.factor(cyl)))+
  geom_boxplot(alpha =0.7, outlier.color="#E74C3C",outlier.shape=16)+
  scale_fill_brewer(palette="Blues")+
  labs(
    title ="Miles per galon",
    x="Cylinders",
    y="Mpg",
    fill="cylinder Legend"
  )+
  theme_minimal()+
  theme(legend.position ="none")

  


  