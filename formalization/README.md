# Lean verification

Over the real plane, every nonzero integral power of either shear carries the opposite open cone into its own cone. Lean proves that every alternating word of the displayed odd form moves each vector in the starting cone. The general free-subgroup argument, measured torus action, Borel reduction and nonhyperfiniteness remain in the paper.

The checked declaration is `TorusShears.odd_word_moves`. [Source](Shears.lean) · [Pinned CI](../.github/workflows/lean.yml)

```sh
cd formalization
lake env lean -DwarningAsError=true Shears.lean
```

CI compares the compiler output with the committed axiom report.
