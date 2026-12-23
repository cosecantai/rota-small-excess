Ancillary files for the paper

    "Rota’s basis conjecture with few extra parallel classes"
    by Sidhartha Mani and Pranjal Mittal (Coresource AI, Inc.)

The repository contains the paper, formal proofs in Lean 4 with Mathlib,
and finite checks.

The graph theorem is included in the proof. The proof gives no explicit starting rank.
The example in Section 5 is outside the formal audit.

FILES

  paper/rota_small_excess.pdf, paper/rota_small_excess.tex
      The paper and its LaTeX source.

  README.md
      The statements, a guide to the formal proofs and the build instructions.

  RotaSmallExcess.lean, RotaSmallExcess/, lakefile.toml, lean-toolchain, lake-manifest.json
      The Lean development.

  RotaSmallExcess/Placement.lean    Placement of exceptional labels.
  RotaSmallExcess/Slots.lean        Paired slots for list edge coloring.
  RotaSmallExcess/Cutoff.lean       Bounds on the remaining deficits.
  RotaSmallExcess/Triangles.lean    Completion of the partially filled grid.
  RotaSmallExcess/Full.lean         Theorem 1.1 and the three other conclusions.
  vendor/README.md                 Sources and licenses for the graph proofs.

  Audit.lean, scripts/verify.py, scripts/Replay.lean
      Statement checks, axiom checks and kernel replay.

  scripts/checks.py
      Finite diagnostics using only the Python standard library.

HOW TO REPRODUCE

  Install elan, Git and Python 3.10 or later. From the directory containing
  lakefile.toml, run

    lake exe cache get
    lake build
    lake env lean Audit.lean

  Audit.lean includes the following checks.

    #print axioms RotaSmallExcess.rotaSmallExcess
    #print axioms RotaSmallExcess.onePercent
    #print axioms RotaSmallExcess.eightBasisPoints
    #print axioms RotaSmallExcess.frequencyCriterion

  The only reported axioms are propext, Classical.choice and Quot.sound.
  To run the build, audit and kernel replay together, run

    python3 scripts/verify.py

  To run the separate finite diagnostics, run

    python3 scripts/checks.py

  To rebuild the paper with TeX Live and latexmk, run

    cd paper
    latexmk -pdf -halt-on-error rota_small_excess.tex

LICENSE

  The paper (rota_small_excess.tex and rota_small_excess.pdf) is licensed under the
  Creative Commons Attribution 4.0 International License. See paper/LICENSE.
  The Lean development in RotaSmallExcess/ and the Python scripts are licensed
  under the Apache License 2.0. See LICENSE in the top directory. The third-party
  proofs in vendor/ retain their own license. See vendor/LICENSE.
