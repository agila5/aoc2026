library(here)

# Part 1 -----------------------------------------------------------------
base_pattern <- c("r", "o", "y", "g", "b", "v")
distances <- matrix(
  data = c(
    6, 1, 2, 3, 4, 5, 
    5, 6, 1, 2, 3, 4, 
    4, 5, 6, 1, 2, 3, 
    3, 4, 5, 6, 1, 2, 
    2, 3, 4, 5, 6, 1, 
    1, 2, 3, 4, 5, 6
  ), 
  nrow = 6, 
  ncol = 6, 
  byrow = TRUE, 
  dimnames = list(base_pattern, base_pattern)
)

current_col <- "r"
list_of_cols <- (readLines(here("R", "day02", "input.txt")) |> strsplit(""))[[1]]
sum_of_distances <- 0

for (col in list_of_cols) {
  dist <- distances[current_col, col]
  sum_of_distances <- sum_of_distances + dist
  current_col <- col
}
sum_of_distances

# Part 2 -----------------------------------------------------------------
list_of_cols <- (readLines(here("R", "day02", "input.txt")) |> strsplit(""))[[1]]
list_of_cols <- factor(list_of_cols, levels = c("r", "v", "b", "g", "y", "o"), , ordered = TRUE)
list_of_cols <- sort(list_of_cols)

current_col <- "r"
sum_of_distances <- 0

for (col in list_of_cols) {
  dist <- distances[current_col, col]
  sum_of_distances <- sum_of_distances + dist
  current_col <- col
}
sum_of_distances
