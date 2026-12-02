library(tibble)
library(dplyr)

dusty_shed <- function(file, n_items = 3, tramo = "first") {
  df <- readLines(file) |> 
  as_tibble() |> 
  mutate(value = as.integer(value))

  if (tramo == "first") {
    result <- df |> count(value) |> arrange(desc(n)) |> head(n_items) |> summarise(prod(value)) |> 
      pull()

  }
  
  if (tramo == "last") {
    result <- df |> count(value) |> arrange(n) |> head(n_items) |> summarise(prod(value))  |> 
      pull()
  }

  result
}

