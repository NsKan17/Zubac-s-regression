adv_stats<-read.csv('player_advanced_no_awards.csv')
stats <- read.csv("player_stats_no_awards.csv")

library(tidyverse)
library(janitor)

adv_stats <- adv_stats |>
  clean_names() |>
  mutate(season= str_extract(season, "^\\d{4}"))
adv_stats$season = as.factor(adv_stats$season)
stats <- stats |>
  clean_names() |>
  mutate(season= str_extract(season, "^\\d{4}"))
stats$season = as.factor(stats$season)
adv_stats <- adv_stats[-c(4,5), ]
stats <- stats[-c(4,5), ]

adv_stats |>
  ggplot(aes(x = season, y = ws, group = 1)) +
    geom_point()+
    geom_line()+ 
    theme_minimal()+
  labs( y= "Win shares",
        title = "Zubac's average winshare per season")
