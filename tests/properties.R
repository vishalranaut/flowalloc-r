library(flowalloc)
set.seed(106)

# Parallel edges, disconnected sinks and zero demand retain flow certificates.
g <- data.frame(from = c(1, 1, 2, 3, 1), to = c(2, 2, 3, 1, 3), capacity = c(1, 2, 3, 1, 1), cost = c(1, 4, -1, 3, 8))
for (demand in 0:6) {
  a <- min_cost_flow(g, 1, 3, demand)
  stopifnot(a$cost == c(0, 0, 3, 6, 14, 14, 14)[demand + 1])
  if (!a$feasible) {
    boundary <- g$from %in% a$cut & !g$to %in% a$cut
    stopifnot(sum(g$capacity[boundary]) == a$delivered)
  }
}
stopifnot(min_cost_flow(g, 1, 4, 1)$delivered == 0)
