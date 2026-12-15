library(flowalloc)
set.seed(2607)
destination <- commandArgs(trailingOnly = TRUE)
file <- if (length(destination)) destination[1] else "docs/example.png"
png(file, width = 1440, height = 720, res = 144, bg = "#FAFBF9")
ink <- "#152E43"
teal <- "#087D77"
rust <- "#C84B27"
gold <- "#E2B040"
muted <- "#536878"
fog <- "#DDE7E8"
par(family = "sans", fg = ink, col = ink, col.lab = muted, col.axis = muted,
    mar = c(4.1, 4.8, 4.8, 1.6), las = 1, mgp = c(2.7, .65, 0), tcl = 0)
heading <- function(title, subtitle) {
  mtext(title, side = 3, line = 2.58, adj = 0, cex = 1.32, font = 2, col = ink)
  mtext(subtitle, side = 3, line = 1.06, adj = 0, cex = .91, col = muted)
}
canvas <- function(x, y, xlab, ylab, ticks = TRUE) {
  plot(x, y, type = "n", axes = FALSE, xlab = "", ylab = "")
  abline(h = axTicks(2), col = fog)
  if (ticks) axis(1)
  axis(2)
  mtext(xlab, 1, line = 2.4, cex = .94, col = muted)
  mtext(ylab, 2, line = 3.3, cex = .94, col = muted, las = 0)
}

g <- data.frame(from = c(1, 1, 2, 2, 3, 3, 4, 5), to = c(2, 3, 4, 5, 4, 5, 6, 6),
                cost = c(0, 0, 1, 2, 2, 20, 0, 0), capacity = 1)
fit <- min_cost_flow(g, 1, 6, 2)
x <- c(0, 1, 1, 3, 3, 4)
y <- c(0, 1, -1, 1, -1, 0)
plot(x, y, type = "n", xlim = c(-.35, 4.35), ylim = c(-1.5, 1.5),
     axes = FALSE, xlab = "", ylab = "")
heading("Undoing a greedy assignment", "Two units routed left to right. The selected paths cost 4 in total. The greedy pair costs 21.")
for (i in seq_len(nrow(g))) {
  a <- g$from[i]
  b <- g$to[i]
  on <- fit$flow[i] > 0
  segments(x[a], y[a], x[b], y[b], col = if (on) teal else "#AFBFC8",
           lty = if (on) 1 else 2, lwd = if (on) 5 else 2)
  if (g$cost[i] > 0) {
    u <- .67 * x[a] + .33 * x[b]
    v <- .67 * y[a] + .33 * y[b]
    points(u, v, pch = 21, cex = 2.85, bg = "white", col = fog)
    text(u, v, g$cost[i], cex = .85, col = ink)
  }
}
points(x, y, pch = 21, cex = 5, bg = ink, col = "white")
text(x, y, c("S", "A", "B", "X", "Y", "T"), col = "white", font = 2)
invisible(dev.off())
