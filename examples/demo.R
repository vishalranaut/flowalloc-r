library(flowalloc)
set.seed(7321)
net <- data.frame(from = c(1, 1, 2, 3), to = c(2, 3, 4, 4),
                  capacity = c(2, 3, 3, 3), cost = c(2, 5, -1, 1))
min_cost_flow(net, 1, 4, 4)
