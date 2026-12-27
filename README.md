# Cascade

The mathematical source of Cascade: Lean developments, their exposition (`NATIVE/BOOK`), benchmarks and native tools. The research corpus, CascadeLab, the research server and guidance live in [Cascade-Development-Environment](https://github.com/WillWhittakerDHP/Cascade-Development-Environment).

## Candidate 1.1.0-rc.2

This branch holds a candidate that nobody has adopted. The adopted release is 1.0.1 (tag `v1.0.1`), and nothing here changes that. The candidate is 1.0.1 as released, with the research corpus of [Chalkboard](https://github.com/WillWhittakerDHP/Chalkboard) `10189c8a6664877f51f3170aa1979a218ac989bb` beside it as a second library, `CascadeMemory`. No declaration of 1.0.1 is changed or moved. `NATIVE/EDITION.json` pins the sources, the toolchain, Mathlib and the instruments.

Check the files (manifest `ea62edadd24e473979fc20b084ce804b9dd3d4739566338aa7166916bc42f6fe`), build everything, and make the same bytes again from the pinned commit:

```sh
(cd NATIVE && sha256sum -c --quiet ../NATIVE_MANIFEST.sha256)
(cd NATIVE/LEAN && lake exe cache get && lake build && lake build cascade-docs)
git clone https://github.com/WillWhittakerDHP/Chalkboard chalkboard
git -C chalkboard checkout 10189c8a6664877f51f3170aa1979a218ac989bb
python3 chalkboard/scripts/releases.py candidate 1.1.0-rc.2 again && diff -r NATIVE again/NATIVE
```

`lake build` ends with `CorpusAudit`, which imports both libraries and lists the axioms the corpus reaches. Give a Lean process this project's build or a developing copy of `CascadeMemory`, never both: Lean takes a module root from the first place on its path that has it, so the second copy is hidden without a word.

## Releases

The adopted release is **1.0.1** (tag `v1.0.1`), on Lean 4.36.0 and Mathlib v4.36.0. Cascade is developed continuously, and any part of it can be reopened: a change is made in a later version.

- **Major**: a consequential incompatible change to foundations, meanings or capabilities.
- **Minor**: a compatible extension or new capability.
- **Patch**: a compatible correction or improvement.

Adoption is a release tag plus a change of the single `active_release` pointer in the Development Environment's `VERSIONS.json`, which also records the builds of each release with their toolchain, Mathlib pins and verification evidence.

## Verify a checkout

```sh
cd NATIVE && sha256sum -c ../NATIVE_MANIFEST.sha256      # every native file, byte for byte
sha256sum ../NATIVE_MANIFEST.sha256                       # 1.0.1: 385de38018e0bcf059cffccc200704bda87460ff3b932054d06386cabc6188e6
```

`NATIVE/LEAN` is a Lake project.
