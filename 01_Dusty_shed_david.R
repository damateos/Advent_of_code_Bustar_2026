library(tibble)
library(dplyr)
# df <- readLines("input/01_input") |> 
df <- readLines("private/01_input") |> 
  as_tibble() |> 
  mutate(value = as.integer(value))

df |> count(value) |> arrange(desc(n)) |> head(3) |> summarise(prod(value))
df |> count(value) |> arrange(n) |> head(3) |> summarise(prod(value))
