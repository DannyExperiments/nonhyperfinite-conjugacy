# Nonhyperfinite Conjugacy of Finitely Generated Discrete Subgroups

[![Lean · alternating torus shears](https://github.com/DannyExperiments/nonhyperfinite-conjugacy/actions/workflows/lean.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/nonhyperfinite-conjugacy/actions/workflows/lean.yml)
[![Repository verification](https://github.com/DannyExperiments/nonhyperfinite-conjugacy/actions/workflows/verify.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/nonhyperfinite-conjugacy/actions/workflows/verify.yml) · [![Replay verification](https://github.com/DannyExperiments/nonhyperfinite-conjugacy/actions/workflows/replay.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/nonhyperfinite-conjugacy/actions/workflows/replay.yml) · [![PDF build](https://github.com/DannyExperiments/nonhyperfinite-conjugacy/actions/workflows/pdf.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/nonhyperfinite-conjugacy/actions/workflows/pdf.yml)
[![DOI](visualization/version-doi.svg)](https://doi.org/10.5281/zenodo.24624846)

**Can conjugacy on finitely generated discrete subgroups of a Lie group fail essential hyperfiniteness?** Yes. In a connected six-dimensional Lie group, the standard integral action on the two-torus reduces continuously to conjugacy on a family of rank-three free abelian subgroups.

[PDF](paper/manuscript.pdf) · [LaTeX](paper/manuscript.tex) · [Original question](https://arxiv.org/pdf/2512.24996v1#page=106) · [Catalog Q2023](https://github.com/10m-u/open-problems-catalog/blob/ca8d4d44ba3db527f19f28928c240168f545ecfe/problems/mathematics/topology-part-1.md#q2023)

## Illustrated guide

![The upper slice records the shift. The lower slice supplies the integer lattice preserved by the endpoint shear. The figure displays a finite window from each infinite slice.](visualization/construction.gif)

The upper slice records the shift. The lower slice supplies the integer lattice preserved by the endpoint shear. The figure displays a finite window from each infinite slice. [Open the explorer](visualization/index.html) · [Download offline explorer](https://raw.githubusercontent.com/DannyExperiments/nonhyperfinite-conjugacy/v1.0.0/visualization/construction-explorer.zip) · [Rendering source](visualization/render.py)

## Proof idea

Embed a torus point as the offset of the height-one slice of a translation lattice. The common height-zero slice forces each conjugating matrix to preserve the integer lattice. On the torus, two integer shears generate a free group and almost every orbit has a four-regular tree graph. The boundary of each finite class obstructs hyperfiniteness.

[Full proof](proof/PROBLEM_AND_PROOF.md)

## Reproduce the checks

The internal audit verifies the subgroup family, Chabauty continuity, exact conjugacy test, free group action and finite-class boundary argument. A standard-library exact replay checks 729 rational lattice coordinates under a shear and a lift change. [Replay instructions](REPRODUCIBILITY.md) · [Math audit](audits/public_safe_reports/MATHEMATICAL_AUDIT.md) · [Literature audit](audits/public_safe_reports/LITERATURE_AUDIT.md)

The result addresses the existential question. The full Borel degree of ambient conjugacy, minimal dimension and restrictions to semisimple ambient groups remain outside its scope.

## Lean verification

Over the real plane, every nonzero integral power of either shear carries the opposite open cone into its own cone. Lean proves that every alternating word of the displayed odd form moves each vector in the starting cone. The general free-subgroup argument, measured torus action, Borel reduction and nonhyperfiniteness remain in the paper. [Source and replay](formalization/README.md)
