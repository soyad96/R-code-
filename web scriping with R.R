library(rvest)
library(dplyr)
  
  url <-"https://www.prothomalo.com/"
  page <- read_html(url)
  
  nodes <- page%>% html_elements("h3 a")
  
  
  titles<-nodes %>% html_text(trim=TRUE)
  
  links<- nodes %>% html_attr("href")
  
links<-url_absolute(links ,url)
title_link<-data.frame(
  title=titles,
  link=links,
  stringsAsFactors = FALSE
)
title_link <- title_link %>%
  filter(!is.na(link), title != "")
head(title_link)