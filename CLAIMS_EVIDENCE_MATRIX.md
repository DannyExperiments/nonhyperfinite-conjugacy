# Claims and evidence

| Claim | Evidence | Scope |
| --- | --- | --- |
| Yes. In a connected six-dimensional Lie group, the standard integral action on the two-torus reduces continuously to conjugacy on a family of rank-three free abelian subgroups. | [Paper](paper/manuscript.pdf), [proof](proof/PROBLEM_AND_PROOF.md), [mathematical audit](audits/public_safe_reports/MATHEMATICAL_AUDIT.md) | Exact theorem scope |
| Replay checks | [Replay source](verification/src/replay.py), [output](verification/logs/replay.txt) | Finite exact tests |
| Contribution relative to prior work | [Literature audit](audits/public_safe_reports/LITERATURE_AUDIT.md) | Sources searched on 28 November 2026 |

## Lean verification

Over the real plane, every nonzero integral power of either shear carries the opposite open cone into its own cone. Lean proves that every alternating word of the displayed odd form moves each vector in the starting cone. The general free-subgroup argument, measured torus action, Borel reduction and nonhyperfiniteness remain in the paper. [Source and replay](formalization/README.md)
