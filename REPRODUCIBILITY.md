# Reproducibility

Run from the repository root with Python 3.9 or newer.

    python3 -I scripts/verify_repository.py
    python3 verification/src/replay.py

The internal audit verifies the subgroup family, Chabauty continuity, exact conjugacy test, free group action and finite-class boundary argument. A standard-library exact replay checks 729 rational lattice coordinates under a shear and a lift change.

[Expected exact output](verification/logs/replay.txt) · [PDF build instructions](paper/BUILD.md) · [Visualization replay](visualization/README.md)
