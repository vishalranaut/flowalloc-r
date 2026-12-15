# Minimum Cost Routing with Residual Certificates

Every edge has a reverse residual arc that can cancel earlier allocations. Node potentials keep all traversable reduced costs nonnegative.

## Solver

A virtual zero-cost source reaches every vertex. Bellman-Ford relaxation from that source initializes feasible potentials, including for negative edges. Negative cost cycles in the original positive-capacity graph are explicitly rejected. At each step a dense Dijkstra search identifies the cheapest augmenting path. Update potentials by the smaller of each distance and the sink distance. Unreachable vertices therefore retain feasible reduced costs.

The solver checks capacities and node balances. Infeasible requests return the reachable side of the final residual cut. Check the residual cost certificate independently by applying forward and reverse inequalities to the reported potentials. Complexity per augmentation is quadratic in vertices plus linear in edges. The solver uses exact integer arithmetic within conservative double precision limits and targets small or medium networks.
