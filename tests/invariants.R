library(flowalloc)
set.seed(721)
# A greedy first assignment must be undone to reach the optimum.
g <- data.frame(from = c(1, 1, 2, 2, 3, 3, 4, 5), to = c(2, 3, 4, 5, 4, 5, 6, 6),
                cost = c(0, 0, 1, 2, 2, 20, 0, 0), capacity = 1)
a <- min_cost_flow(g, 1, 6, 2)
b <- min_cost_flow(g, 1, 6, 3)
stopifnot(a$cost == 4, a$flow[3] == 0, !b$feasible, b$delivered == 2, 1 %in% b$cut)
paths <- as.matrix(expand.grid(rep(list(0:1), nrow(g))))
valid <- apply(paths, 1, function(f) {
  all(vapply(1:6, function(i)sum(f[g$from == i]) - sum(f[g$to == i]), 0) == c(2, 0, 0, 0, 0, -2))
})
for (i in 1:25) {
  g$cost <- sample(-5:7, nrow(g), replace = TRUE)
  opt <- min(paths[valid,] %*% g$cost)
  stopifnot(min_cost_flow(g, 1, 6, 2)$cost == opt)
}
bad <- data.frame(from = 1:2, to = 2:1, cost = -1, capacity = 2)
stopifnot(inherits(try(min_cost_flow(bad, 1, 2, 1), silent = TRUE), "try-error"))

parallel_edges <- data.frame(from = c(1, 1, 2), to = c(2, 2, 3),
                             cost = c(4, -1, 1), capacity = c(3, 2, 5))
split_flow <- min_cost_flow(parallel_edges, 1, 3, 4)
stopifnot(split_flow$delivered == 4, all(split_flow$flow == c(2, 2, 4)),
          split_flow$cost == 10)
