# Cascade

The mathematical source of Cascade: Lean developments, their exposition (`NATIVE/BOOK`), benchmarks and native tools, and the research corpus as each edition holds it. The developing corpus, CascadeLab, the research server and guidance live in [Chalkboard](https://github.com/WillWhittakerDHP/Chalkboard).

## Releases

The adopted release is **1.1.0** (tag `v1.1.0`), on Lean 4.36.0 and Mathlib v4.36.0. It is 1.0.1, unchanged, with the research corpus of [Chalkboard](https://github.com/WillWhittakerDHP/Chalkboard) at `64d17b214b7fbd84860f85fa9b141cfdd4c75f4c` beside it as a second library, `CascadeMemory`. `NATIVE/EDITION.json` pins its sources, toolchain and instruments. Cascade is developed continuously, and any part of it can be reopened: a change is made in a later version.

- **Major**: a consequential incompatible change to foundations, meanings or capabilities.
- **Minor**: a compatible extension or new capability.
- **Patch**: a compatible correction or improvement.

Adoption is a release tag plus a change of the single `active_release` pointer in Chalkboard's `VERSIONS.json`, which also records the builds of each release with their toolchain, Mathlib pins and verification evidence.

## Verify a checkout

```sh
cd NATIVE && sha256sum -c ../NATIVE_MANIFEST.sha256      # every native file, byte for byte
sha256sum ../NATIVE_MANIFEST.sha256                       # 1.1.0: dadbaa63114605ac9dce0c0cbf61d311d8edb23a726778c55f5ef635f1d1643b
```

`NATIVE/LEAN` is a Lake project. `lake exe cache get && lake build` ends with `CorpusAudit`, which imports both libraries and lists the axioms the corpus reaches. Give a Lean process this project's build or a developing copy of `CascadeMemory`, never both: Lean takes a module root from the first place on its path that has it, so the second copy is hidden.

The same bytes can be made again from the pinned commit:

```sh
git clone https://github.com/WillWhittakerDHP/Chalkboard chalkboard
git -C chalkboard checkout 64d17b214b7fbd84860f85fa9b141cfdd4c75f4c
python3 chalkboard/scripts/releases.py candidate 1.1.0 again && diff -r NATIVE again/NATIVE
```
