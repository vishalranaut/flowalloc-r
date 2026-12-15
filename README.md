# flowalloc-r

Route a fixed quantity through a directed network and audit the resulting flow or shortfall.

Every edge has a reverse residual arc that can cancel earlier allocations. Node potentials keep all traversable reduced costs nonnegative.

![Undoing a greedy assignment](docs/example.png)

## Why can the cheapest first assignment be expensive?

A seeded assignment problem with 60 suppliers and 60 receivers required 60 augmentations and cost 197. The small example in the figure uses a reverse edge to correct an earlier decision.

This result comes from the seeded synthetic benchmark on R 4.5.0. The chart uses a separate reproducible demonstration.

## Try it locally

Use R 4.2 or later with PNG graphics support. All computations use packages bundled with R. From the repository root, run the following commands.

```sh
R CMD INSTALL .
Rscript --vanilla examples/demo.R
Rscript --vanilla examples/figure.R
```

```r
library(flowalloc)
set.seed(7321)
net <- data.frame(from=c(1,1,2,3), to=c(2,3,4,4),
                  capacity=c(2,3,3,3), cost=c(2,5,-1,1))
min_cost_flow(net, 1, 4, 4)
```

A list with per-edge flow, total cost, delivered amount, feasibility flag, node potentials, augmentation count and the source side of a blocking cut on failure.

## API

- `min_cost_flow(edges, source, sink, demand)`

See [implementation notes](docs/design.md) for assumptions, costs and limitations. The [reference manual source](man/min_cost_flow.Rd) documents each argument.

## Verification evidence

All feasible binary flows on a small network are enumerated for 25 different cost vectors. Other cases check a disconnected destination, a negative cycle, parallel edges and a cut certificate. See [property tests](tests/properties.R).

## Reproduce the checks

```sh
bash verify.sh
```

The script builds the source archive, checks it in a temporary directory, runs the example, and executes the [benchmark](benchmarks/measure.R). Numerical checks live in [tests/invariants.R](tests/invariants.R). Timings depend on the R build, hardware and system load.

Licensed under [Apache 2.0](LICENSE).
