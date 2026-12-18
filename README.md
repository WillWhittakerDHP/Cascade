# Cascade

The mathematical source of Cascade: Lean developments, their exposition (`NATIVE/BOOK`), benchmarks and native tools. Research support (CascadeLab, CascadeRuntime, the research server, guidance, commissions and research registers) lives in [Cascade-Development-Environment](https://github.com/WillWhittakerDHP/Cascade-Development-Environment).

## Releases

Cascade is versioned as one continuously developed mathematical system. Books remain divisions of subject matter, not version boundaries.

| Version | Tag | Mathematics | Status |
| --- | --- | --- | --- |
| **1.0.0** | `v1.0.0` | Books I–II exactly as **N-r2** (the bounded repair of Version N locked for Book III) | adopted |
| 1.0.1-rc.2 | — (branch `candidate/1.0.1-rc.2`) | 1.0.0 carried to Lean 4.36.0 / Mathlib v4.36.0: six proof-level adaptations, `Question.field` marked `noncomputable`, the build audit admitting Lean's generated constructor-index pairs; every statement unchanged | prerelease, not adopted |
| 1.0.2-rc.1 | — (branch `candidate/1.0.2-rc.1`) | 1.0.1 with one bounded correction to Book I §10.3 (the sentence on one arbitrary question about the inside), sustained by the Owner on the RR-14 objection; prose only, no `.lean` file changed | prerelease, not adopted |

- **Major**: a consequential incompatible change to existing foundations, meanings or capabilities.
- **Minor**: a compatible extension or new capability.
- **Patch**: a compatible correction or improvement.
- Prereleases (`1.1.0-rc.1`) and research branches carry work that is *available* without being *adopted*. Adoption is a release tag plus a change of the single `active_release` pointer in the Development Environment's `VERSIONS.json`.

A release's mathematics never changes after tagging. Computational builds of a release (`1.0.0+lean4.35.0`, `1.0.0+lean4.36.0`) are recorded in the Development Environment, with their toolchain, Mathlib pins and verification evidence; a build never edits a `.lean` file.

## Historical identities

Historical names are kept, not rewritten: tags `historical/N` (Version N, 2026-12-01), `historical/N-r1-candidate` (superseded, never adopted, on a side commit) and `historical/N-r2` (the adopted repair). Each commit holds the exact contents of its archive; the archive digests are in the commit messages. Versions L and M predate this repository and are not imported here.

## Verify a checkout

```sh
cd NATIVE && sha256sum -c ../NATIVE_MANIFEST.sha256      # every native file, byte for byte
sha256sum ../NATIVE_MANIFEST.sha256                       # 1.0.0: 3d348586edf5eb4eb9b4612e385a5260d4c61c40475501bdc74a31bd137239a8
                                                          # candidate/1.0.1-rc.2: 385de38018e0bcf059cffccc200704bda87460ff3b932054d06386cabc6188e6
```

`NATIVE/LEAN` is a Lake project (Lean 4.35.0 and its pinned Mathlib in 1.0.0, as adopted; Lean 4.36.0 and Mathlib v4.36.0 on the candidate branch `candidate/1.0.1-rc.2`).

## Experimental and research mathematics

Branches under `experimental/` hold developments that are available for continuing research but are **not** part of any release: they may import released mathematics, never the reverse. `experimental/book-iii-phase-a` carries the Book III Phase A Lean collected on the Development Environment's `research/book-iii` branch, with its provenance.
