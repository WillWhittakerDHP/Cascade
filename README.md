# Cascade

The mathematical source of Cascade: Lean developments, their exposition (`NATIVE/BOOK`), benchmarks and native tools. The research corpus, CascadeLab, the research server and guidance live in [Cascade-Development-Environment](https://github.com/WillWhittakerDHP/Cascade-Development-Environment).

## Candidate 1.1.0-rc.1

This branch holds a candidate that nobody has adopted. The adopted release is 1.0.1 (tag `v1.0.1`), and nothing here changes that. The candidate is 1.0.1 as released, with the research corpus of [Chalkboard](https://github.com/WillWhittakerDHP/Chalkboard) `d3a3d9abf37567bfbbe6d7d1f2827d5bec828403` beside it as a second library, `CascadeMemory`. No declaration of 1.0.1 is changed or moved. `NATIVE/EDITION.json` pins the sources, the toolchain, Mathlib and the instruments.

Check the files (manifest `88791266a7b55820acb00100ea0174fbff2f2185b0b71c5095a40fc26e30baab`), build everything, and make the same bytes again from the pinned commit:

```sh
(cd NATIVE && sha256sum -c --quiet ../NATIVE_MANIFEST.sha256)
(cd NATIVE/LEAN && lake exe cache get && lake build && lake build cascade-docs)
git clone https://github.com/WillWhittakerDHP/Chalkboard chalkboard
git -C chalkboard checkout d3a3d9abf37567bfbbe6d7d1f2827d5bec828403
python3 chalkboard/scripts/releases.py candidate 1.1.0-rc.1 again && diff -r NATIVE again/NATIVE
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
