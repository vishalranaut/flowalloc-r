\name{min_cost_flow}
\alias{min_cost_flow}
\title{Minimum Cost Routing with Residual Certificates}
\description{Route a fixed quantity through a directed network and audit the resulting flow or shortfall.}
\usage{
min_cost_flow(edges, source, sink, demand)
}
\arguments{
  \item{edges}{Data frame with integer from, to, capacity and cost columns. Vertices start at one.}
  \item{source}{Source vertex.}
  \item{sink}{Distinct destination vertex.}
  \item{demand}{Nonnegative integer requested flow.}
}
\value{A list with per-edge flow, total cost, delivered amount, feasibility flag, node potentials, augmentation count and the source side of a blocking cut on failure.}
\details{Every edge has a reverse residual arc that can cancel earlier allocations. Node potentials keep all traversable reduced costs nonnegative.}
\examples{
set.seed(7321)
net <- data.frame(from=c(1,1,2,3), to=c(2,3,4,4),
                  capacity=c(2,3,3,3), cost=c(2,5,-1,1))
min_cost_flow(net, 1, 4, 4)
}
