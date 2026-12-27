# Checks on the module-system sources

Run on 27 December 2026 on the Lean sources of the commit that added this directory, with Lean `v4.35.0` and Mathlib
`56a00585`, on x86_64 Linux (16 cores, 125 GiB). Commands and prerequisites are in [VERIFY.md](../../VERIFY.md).

| Check | Result | Output |
|---|---|---|
| `lake build SchoenfeldRH Solution Challenge` | 9,136 jobs, no error. Two warnings: the deliberate `sorry` in `Challenge.lean`, and an unused variable in `SchoenfeldRH/Explicit/Kernel.lean` that is part of a theorem statement. | |
| `lake comparator --paranoid` | exit 0, "Your solution is okay!". Accepted by the Lean paranoid kernel, lean4lean, nanoda, con-leche, con-ron and Lean's default kernel. | `comparator-paranoid.log` |
| `lake comparator --config …` with nanoda and con-ron as external kernels, the configuration that the check script of PalomarTemplate generates | exit 0, "Your solution is okay!" | `comparator-palomar-style.log` |
| `lake env leanchecker --fresh -v Solution`: the import closure of the theorem replayed into an empty kernel environment | exit 0 | `leanchecker-fresh.log` |
| `#print axioms schoenfeld_strict_bound_iff_riemannHypothesis` | `propext`, `Classical.choice`, `Quot.sound` | |
| `python3 scripts/small/gen.py` | its output is `SchoenfeldRH/Small/Data.lean` byte for byte | |
| the command in `THIRD_PARTY.md` | the upstream hash of `RHPrimeError/Converse.lean` | |
| the hashes in `PrimeNumberTheoremAnd/UPSTREAM.md` | all 62 files match | |

The time lines in the logs are those of the machine above; the long `Exporting` lines of the comparator list the
constants it exports.
