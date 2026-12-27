# Provenance

How this proof was written, which earlier Lean work it used, and what was done to remove the parts that could not be
kept. `THIRD_PARTY.md` lists the third-party files that are in the repository; `docs/cleanroom/` holds the process
documents and the audit of the first version.

The proof was written in November 2026 by AI agents at the request of Andrew Sutherland. **No part of the Lean code
has been reviewed line by line by a human.**

## The first version (25–26 November 2026)

The first version of this project (Lean v4.36.0; not in this repository's history) was written on 25 and 26 November
2026. The analytic argument for x ≥ 30000 was designed and checked numerically by Claude Fable 5.2, formalized by
Claude Fable 5.2 and Claude Opus 5.5 agents, and reviewed and audited by GPT-6.2 Astra agents. It went through two
stages, described in `docs/cleanroom/`:

- Its first complete form included 16 files of [senamakel/erdos-985](https://github.com/senamakel/erdos-985) at
  commit `9538edb7`, which had no licence at that commit, and contained proofs adapted from them. All of those proofs
  were then written again from their statements by agents with no shell and no network, on a machine that never held
  erdos-985. These are the files now in `SchoenfeldRH/Lemmas/`, `ZeroSum/{Basic,RealAxis}.lean` and
  `Explicit/{Kernel,Weighted,LogDeriv,Formula}.lean`. An independent audit passed the result
  (`docs/cleanroom/AUDIT-D.md`, `AUDIT-D-p9.md`). The audit found one six-line passage, in a file that had been kept,
  adapted from [senamakel/schoenfeld-rh](https://github.com/senamakel/schoenfeld-rh) (GPL-3.0); that passage was
  removed and its statement proved again by an agent that could not read it (`ZeroSum/RealAxis.lean`).
- After that stage, 16 theorem *statements* and one definition in a directory `SchoenfeldRH/Base/` were still
  textually those of erdos-985 or restatements of them.

## The second version (26 November 2026)

The commit `0e52d7b`, with which this repository's history starts, is the second version, made by Claude Fable 5.2:

- **`SchoenfeldRH/Base/` was deleted and not consulted.** The agent that made this version did not open those six
  files, erdos-985 or schoenfeld-rh. The definition of ξ and the theorems about its order and Hadamard factorization
  are taken from PrimeNumberTheoremAnd (Apache-2.0), included byte-identical from upstream.
- **`SchoenfeldRH/Xi/` is new.** Its statements were written from the mathematics and from what the files that use
  them need. Three of its four files were proved by Claude agents that were instructed to read only Mathlib, the
  included PrimeNumberTheoremAnd modules and their own file, and to use no network; the fourth (`Compat.lean`)
  restates them in the form used downstream.
- **Four files were adapted to the new interface** (`ZeroSum/Defs.lean`, `ZeroSum/Basic.lean`,
  `ZeroSum/RealAxis.lean`, `Explicit/LogDeriv.lean`), with two further one-line changes in `Explicit/Formula.lean`.
- **The whole project was moved from Lean v4.36.0 to v4.35.0**, which needed two renamed Mathlib lemmas
  (`Lemmas/p8/TsumIntegrable.lean`, `Explicit.lean`).

What this does **not** establish: the other files (`Explicit.lean`, `ZeroSum/Bound.lean`, `Large*.lean`, `Small*`,
`Converse.lean`, `Main.lean`, and the re-proved files listed above) are those of the first version. Some were written
by agents that could read erdos-985 and schoenfeld-rh; they implement this project's own argument, and the audit of
the first version found no passage in them adapted from either repository beyond the one that was replaced. The
instruction given to the provers of the second version is an instruction, not an operating-system jail. Nothing here
is a legal opinion.

## The module port (27 December 2026)

Claude Fable 5.2, in Claude Code, put the 28 files of the project in Lean's module system: each file got the line
`module`, `public import` in place of `import`, and `@[expose] public section` (`public section` in `Challenge.lean`
and `Solution.lean`). No statement and no proof was changed. The 62 PrimeNumberTheoremAnd files already were modules
and are untouched. The generator `scripts/small/gen.py` now writes the same framing, and its output is the committed
`SchoenfeldRH/Small/Data.lean`. The same session wrote `formalization.yaml` and this file, extended the documentation
in `Challenge.lean`, and reran the checks in `VERIFY.md`.

## Third-party Lean work that is used

- **PrimeNumberTheoremAnd** (Apache-2.0): 62 modules, byte-identical to upstream at `a4fb6989`.
- **rh-prime-error** (Apache-2.0): one file, the converse direction, at `c55887da`. Apart from a provenance comment
  and the module framing it is the original file.

No file of erdos-985 or of schoenfeld-rh is in this repository.
