# Attribution

## Licence

This repository is licensed under the GNU Affero General Public License, version 3
or later (AGPL-3.0-or-later), the same licence as the Utsuwa Modded platform it was
extracted from. The full licence text is in [`LICENSE`](LICENSE).

No copyright holder line is asserted here beyond what `LICENSE` and the origin
repository state. This file does not name, guess or invent an author, maintainer or
rights holder.

## What this repository contains

The contents are declarative example packages for the Utsuwa Mod Host:

- `1.0.0/mod.json` and `1.1.0/mod.json` — JSON manifests that declare a mod id,
  version, host API range, capabilities, an exclusive UI claim and one settings
  schema;
- `README.md` — usage notes for those manifests;
- `SHA256SUMS` — digests of the two manifest files.

They contain no executable code, no compiled artifacts, no models, no weights, no
voices, no audio samples, no fonts, no images and no other third-party assets. No
third-party code is vendored, copied or linked here.

## Platform notices

The Utsuwa Modded platform repository ships a `THIRD_PARTY_NOTICES.md` that records
the third-party components used by the platform's own user interface and tooling.
That file describes platform code, not these packages, and it is deliberately not
part of this repository.

## Origin

The provenance of the imported files, including the source commit, blob digests and
the list of later modifications, is recorded in [`PROVENANCE.md`](PROVENANCE.md).
