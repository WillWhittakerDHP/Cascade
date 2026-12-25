# Cascade

The mathematical source of Cascade: Lean developments, their exposition (`NATIVE/BOOK`), benchmarks and native tools. The research corpus, CascadeLab, the research server and guidance live in [Cascade-Development-Environment](https://github.com/WillWhittakerDHP/Cascade-Development-Environment).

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
