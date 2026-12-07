# Provenance

This repository is a selective file export. It is not a history rewrite and it does
not carry the platform history of the project it came from.

## 1. Origin

- Origin repository: `/mnt/Datos-2TB/AI/Tools/utsuwa-modded/core/.git` (the
  `utsuwa-modded` platform checkout; the mod files lived under `mods/bubble-control/`
  in that repository's `feat/bubble-control` worktree at
  `/mnt/Datos-2TB/AI/Tools/utsuwa-modded/tasks/bubble-control`).
- Origin branch: `feat/bubble-control`.
- Origin branch tip at export time: `8292908818341884aaeeed1007b76e50456a1343`.
- Import source commit (the only commit in the range that touched the mod files):
  `9a6604c7f4569e9f37f2cb114a7e3d2a66617cbf`.
- Base of `feat/bubble-control`: `dfc7e02fc08e4a917347335d01a0a474e54e6e92`.
- `core/develop` at export time: `3bfd3a9eb42da739ab3298bd636be66659622d89`.
  `feat/bubble-control` is **not** based on `core/develop`; it branches from
  `dfc7e02`.

## 2. Commits in `dfc7e02..feat/bubble-control`

The branch contains nine commits. Only `9a6604c` is mod-owned; the other eight are
platform work (Rust host, Svelte UI, i18n, browser tests) and are **named but not
copied** into this repository.

| # | Commit (full) | Subject | Class |
| - | ------------- | ------- | ----- |
| 1 | `668d3f511f9f49449b5d7a63d7fdedf606c55d56` | feat(mod-host): add typed client and bubble projection policy | platform-only |
| 2 | `8af2944cfb6eb03fe082881a11c1e27d202149ed` | feat(mod-host): refresh bubble projection on revision and focus | platform-only |
| 3 | `59d2a26f7fd8b6f725977f7bf2510f4a950e59af` | feat(chat): apply bubble control in main and overlay | platform-only |
| 4 | `1cd3f4b42eee65a336c9321b5e15faaf3196dbe8` | fix(mod-host): fail open on projection read errors and stale replies | platform-only |
| 5 | `003781facad470ddfbd67c567a60f6f1447fea38` | feat(settings): add developer-only Mods administration | platform-only |
| 6 | `ae3e3e1deec7a1ad53c3c2eaf6f7138029b6f44c` | feat(mod-host): expose validated settings schema in admin reads | platform-only |
| 7 | `06d54c70df8358eafa9b577909c37b80f660b850` | feat(mod-host): add package approval and lifecycle controls | platform-only |
| 8 | `9a6604c7f4569e9f37f2cb114a7e3d2a66617cbf` | docs(mods): add Bubble Control example packages and fixture hashes | mod-only |
| 9 | `8292908818341884aaeeed1007b76e50456a1343` | fix(mods): localize byte-integrity label | platform-only |

Classification was taken from the file list of each commit (`git show --name-only`):
eight commits touch only platform paths and zero of them touch `mods/bubble-control/`
paths other than in commit 8; commit 8 touches only `mods/bubble-control/` paths.
There are no mixed commits in the range.

Because the branch is based on `dfc7e02` and not on `core/develop` (`3bfd3a9`), the
eight platform commits are not an ancestor of the platform's current development
line, and they are not part of this repository in any form. They remain only in the
origin repository.

## 3. Imported files

All four files were written byte for byte from the same blobs at the import source
commit. The blob identity at `9a6604c` and at the branch tip `8292908` is identical
for every file, so the export equals the branch tip for these paths.

| Path | Size (bytes) | Git blob SHA-1 | SHA-256 |
| ---- | ------------ | -------------- | ------- |
| `1.0.0/mod.json` | 423 | `300faacdf3139100d4054fe188f90c4264eac19a` | `eb8db00252354c8575ded6e1c45471927fcc9b956a9786f1291602a8b113c289` |
| `1.1.0/mod.json` | 423 | `22a7da8ec44cbae263743953e571dcd382e6dcbd` | `7bc2980a2b5467ec2e67a8f2c872ee69ead07ff64a3ee3f1480f41ff6d6a5d70` |
| `README.md` | 1466 | `e88a8143d80ad70483ae5c55f2ee7d8d12e83d22` | `35cf299dead1f2ddc35fddd7b49825acdca047f9f544baddb97286ce5511666e` |
| `SHA256SUMS` | 162 | `01083d4192c422125fa5705cbda46bf4a5073e89` | `a8ab728c561fe4cbc89031d6ad1eb9622358ccb0319deb743495408c988a26f9` |

The `README.md` size and digest above describe the **imported** bytes. The file has
since received one addition; see section 4.

## 4. Modifications after the import

Nothing outside this list was changed, added or removed:

- `LICENSE` — added, byte for byte identical to `LICENSE` at `3bfd3a9` in the origin
  repository (AGPL-3.0, 34,523 bytes, blob `be3f7b28e564e7dd05eaf59d64adba1a4065ac0e`).
- `ATTRIBUTION.md` — added.
- `PROVENANCE.md` — added (this file).
- `README.md` — one "About this repository" section prepended at the top. No original
  line was deleted or altered.
- `tests/package-validate.sh` — added.
- `tests/fixtures/` — added: four manifest fixtures copied from the origin evidence
  directory, plus `tests/fixtures/README.md`.

The two manifests and `SHA256SUMS` were not modified after the import.

## 5. Deliberately not carried

- **Platform code.** The Rust host, the Svelte UI, the i18n catalogues and the browser
  tests from the eight platform commits are platform work, not mod content. They are
  excluded so that this repository stays a distributable package repository.
- **ODD records and internal evidence.** The feature record, the review notes and the
  native-run evidence are process artifacts. Their originals are preserved in the
  origin worktree under `tasks/bubble-control/odd/` and were not copied, moved or
  edited.
- **The deepseek diagnostic patch and its launch script** (`bubble-control-deepseek-diagnostic.patch`,
  `launch-bc6-deepseek-diagnostic.sh`). These are scratch diagnostics for a local
  build and are not part of any package.

Only the four manifest fixtures that the mod's own validation criteria reference were
copied out of the evidence directory; the rest was left in place.

## 6. Identities

- Author and committer of the imported commit `9a6604c7f4569e9f37f2cb114a7e3d2a66617cbf`:
  `Gentle Shell <gentle-shell@agents.local>`, authored 2026-12-04T05:57:55-03:00.
- The import commit in this repository preserves that author name, email and author
  date; its committer is the same resolved identity
  `Gentle Shell <gentle-shell@agents.local>`.
- The two later commits use that same resolved identity as author and committer.

No identity was invented, and no identity was changed to a personal one.

## 7. Package identity

- Mod id: `local.bubble-control` (unchanged).
- Manifest versions: `1.0.0` and `1.1.0` (unchanged).
- Host API range: `1.0.0` to `1.0.0` (unchanged).
- No release tags were created.

## 8. Publication status

This is a **local-only** repository. It has no remotes configured, it has never been
pushed or published, and the planned public name is `utsuwa-mod-bubble-control`. No
release, tag or publication was performed as part of this export.

## 9. Functional validation

Functional validation of these packages against the Mod Host has **not** been done in
or for this repository. It requires the platform port of bubble projection and
suppression into `core/develop`, which is a separate later task. The checks recorded
here are structural only: byte identity with the origin blobs and manifest shape.

## 10. Portability

No absolute-path adaptation was needed. The four imported files contain no absolute
filesystem paths, no home-directory paths and no workstation-specific values: the
manifests are pure JSON declarations, and `README.md` refers to files by repository-
relative path. `SHA256SUMS` uses relative paths. No modification was therefore made
for portability, and none of the original lines of `README.md` were rewritten.
