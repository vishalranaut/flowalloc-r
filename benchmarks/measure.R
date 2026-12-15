library(flowalloc)
set.seed(4201)
for (n in c(10, 30, 60)) {
  left <- 1 + seq_len(n)
  right <- left + n
  g <- data.frame(from = c(rep(1, n), rep(left, each = n), right),
                  to = c(left, rep(right, n), rep(2 * n + 2, n)), capacity = 1,
                  cost = c(rep(0, n), sample(1:100, n * n, TRUE), rep(0, n)))
  tm <- system.time(a <- min_cost_flow(g, 1, 2 * n + 2, n))
  print(c(size = n, seconds = unname(tm[3]), total = a$cost, paths = a$augmentations))
}
