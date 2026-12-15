min_cost_flow <- function(edges, source, sink, demand) {
  stopifnot(is.data.frame(edges), nrow(edges) > 0,
            all(c("from", "to", "capacity", "cost") %in% names(edges)),
            length(source) == 1, length(sink) == 1, length(demand) == 1)
  for (z in list(edges$from, edges$to, edges$capacity, edges$cost, source, sink, demand)) {
    stopifnot(is.numeric(z), all(is.finite(z)), all(z == trunc(z)))
  }
  stopifnot(min(edges$from, edges$to, source, sink) >= 1, source != sink,
            all(edges$capacity >= 0), all(edges$from != edges$to), demand >= 0)
  m <- nrow(edges)
  n <- as.numeric(max(edges$from, edges$to, source, sink))
  stopifnot(n <= 100000, max(edges$capacity, demand) <= 2^50,
            n * max(1, demand) * max(abs(as.numeric(edges$cost))) < 2^49)
  u <- c(edges$from, edges$to)
  v <- c(edges$to, edges$from)
  cost <- c(as.numeric(edges$cost), -as.numeric(edges$cost))
  residual <- c(as.numeric(edges$capacity), numeric(m))
  rev_id <- c(m + seq_len(m), seq_len(m))
  out <- split(seq_along(u), factor(u, levels = seq_len(n)))
  p <- numeric(n)
  if (any(edges$cost < 0)) {
    for (i in seq_len(n)) {
      changed <- FALSE
      for (j in which(residual > 0)) {
        if (p[v[j]] > p[u[j]] + cost[j]) {
          p[v[j]] <- p[u[j]] + cost[j]
          changed <- TRUE
        }
      }
      if (!changed) break
      if (i == n) stop("negative cost cycle")
    }
  }
  sent <- iterations <- 0
  cut <- integer()
  while (sent < demand) {
    dist <- rep(Inf, n)
    dist[source] <- 0
    prev <- integer(n)
    seen <- logical(n)
    repeat {
      x <- which.min(ifelse(seen, Inf, dist))
      if (seen[x] || !is.finite(dist[x])) break
      seen[x] <- TRUE
      if (x == sink) break
      for (j in out[[x]]) {
        if (residual[j] == 0) next
        y <- v[j]
        alt <- dist[x] + cost[j] + p[x] - p[y]
        if (alt < dist[y]) {
          dist[y] <- alt
          prev[y] <- j
        }
      }
    }
    if (!is.finite(dist[sink])) {
      cut <- which(seen)
      break
    }
    p <- p + pmin(dist, dist[sink])
    path <- integer()
    x <- sink
    while (x != source) {
      j <- prev[x]
      path <- c(path, j)
      x <- u[j]
    }
    add <- min(demand - sent, residual[path])
    residual[path] <- residual[path] - add
    residual[rev_id[path]] <- residual[rev_id[path]] + add
    sent <- sent + add
    iterations <- iterations + 1
  }
  flow <- residual[m + seq_len(m)]
  balance <- numeric(n)
  for (j in seq_len(m)) {
    balance[u[j]] <- balance[u[j]] + flow[j]
    balance[v[j]] <- balance[v[j]] - flow[j]
  }
  balance[source] <- balance[source] - sent
  balance[sink] <- balance[sink] + sent
  stopifnot(all(balance == 0), all(residual >= 0),
            all((cost + p[u] - p[v])[residual > 0] >= 0))
  list(flow = flow, cost = sum(flow * edges$cost), delivered = sent,
       feasible = sent == demand, potentials = p, augmentations = iterations, cut = cut)
}
