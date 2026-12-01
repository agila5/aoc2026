library(here)

input <- readLines(here("R", "day01", "input.txt"))
table(input) |> sort(decreasing = TRUE)
table(input) |> sort()
