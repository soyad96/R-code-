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



ggplot(
  mtcars,
  aes(
    x=wt,
    y=mpg
  )
  
)+
  geom_point(size=3)+
  geom_smooth(
    method="lm",
    se=FALSE,
    colour = "red"
  )+
  labs(
    title= "weight vs MPG"
  )
boxplot(
  mtcars$mpg,
  main="Boxplot of mpg",
  col="lightgreen"
)

#### boxplot using ggplot
ggplot(
  mtcars,
  aes(y = mpg)
) +
  geom_boxplot(
    fill = "orange"
  ) +
  labs(
    title = "Boxplot of MPG"
  )
scores <-c(55,60,62,65,68,70,72,75,78,80,150)

boxplot(
  scores,
  mian =" boxplot of the score ",
  col="pink"
)

Q1<-quantile(scores,0.25)
Q3<-quantile(scores,0.75)
IQR_values<-IQR(scores)
lower<-Q1-1.5*IQR_values
upper<-Q3+1.5*IQR_values
scores[scores<lower | scores>upper]

ggplot(
  mtcars,
  aes(
    x=wt,
    y=mpg
  )
)+ 
  geom_point(
    size=3,
    colour = "blue"
  )+
  labs(
    tile=" weight vs mpg",
    x="weight",
    y="miles per gallon"
    
    )

ggplot(
  mtcars,
  aes(
    x=wt,
    y=mpg
    
  )
)+
  geom_point(sixe=3)+
  geom_smooth(method="lm",
              se=FALSE,
              color="red")+
  labs(title="weight vs mpg")
              
  #### correlation analysis 

cor(
  mtcars $wt,
  mtcars $mpg
  
)

cor_matrix <- cor(mtcars)

cor_matrix

corrplot(
  cor_matrix,
  method = "color",
  type = "upper"
)


  