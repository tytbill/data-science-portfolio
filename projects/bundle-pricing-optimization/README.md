# Bundle Pricing Optimization

*UC Berkeley IEOR 240 · Team project · Fall 2026*

We tested whether a smaller menu of bundled products could retain most of the profit of a full mixed-bundling model. For each customer segment, we ranked products by willingness to pay minus unit cost, retained all intermediate positive-margin bundles, and combined the candidates across segments. Both menus were priced with the same mixed-integer linear program.

| Experiment | Result |
| --- | --- |
| Four-product streaming example | Six candidates matched the full 15-candidate optimum of $825 in modeled monthly profit. Retaining only the last bundle on each path produced $780. |
| 30 synthetic ten-product markets | 77.4× median paired speedup, 99.19% mean profit retention, and an exact profit match in 20 of 30 markets. |
| Largest observed loss | Adding back one omitted two-product bundle restored the full-menu profit in the worst test case. |

Run times include menu generation, model building, solving, and solution extraction under matched solver settings. All markets used synthetic inputs.

[Back to portfolio](../../README.md)
