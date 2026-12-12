## About this repository

This repository is the independent home of the Bubble Control example packages. The packages are declarative only: the behaviour they configure — chat bubble projection, bubble suppression and the Mods administration UI — lives in the Utsuwa Modded platform, which provides the `bubble.visibility` capability these manifests claim. Validation against the Mod Host has **not** been done in or for this repository, and nothing here is bundled, preinstalled or distributed. The manifest ids (`local.bubble-control`) and versions (`1.0.0`, `1.1.0`) are unchanged from the import.

# Bubble Control example packages

These two declarative JSON packages are repository examples and test fixtures. They are not bundled, preinstalled, or distributed with Utsuwa.

| File | Validation fixture | Purpose |
| --- | --- | --- |
| `1.0.0/mod.json` | F1 | Install and activate |
| `1.1.0/mod.json` | F2 | Update and roll back with the same settings schema |

Both files preserve the bytes defined by the Mod Host functional validation fixtures. Do not reformat them: even a whitespace change changes their identity. To check the fixture bytes from this directory, run `sha256sum --check SHA256SUMS`. A matching digest identifies the exact bytes, not the package's author.

In an isolated Utsuwa desktop profile, opt in to Mods administration under **Settings → Developer**, then open **Settings → Mods**. Import `1.0.0/mod.json` using its full local path. Inspect and explicitly approve the package, then activate it separately. Use `1.1.0/mod.json` to test an update and the installed mod's **Rollback** action to return to `1.0.0`. Rollback does not necessarily leave the restored package active; check its displayed state. Uninstall preserves local settings; purge is a separate action.

The `mode` setting starts at `observe`. `observe` and `show-normal` leave the native bubble alone. `hide-when-present` suppresses a bubble the native UI would otherwise display; the mod does not generate content or change the app's display or provider settings.

### Validating the packages

`sh tests/package-validate.sh` checks the two manifests structurally. It needs `sh`, `sha256sum` (coreutils) and `python3` on `PATH`, and it can be run from any working directory because it moves to the repository root itself. It compares the manifest bytes with `SHA256SUMS` and checks each manifest's shape, stopping at the first failure with a non-zero exit status. It is not a functional test: it never installs, approves, activates, suppresses a bubble or rolls back anything. The manual procedure is in [docs/INSTALL-AND-MANUAL-TEST.md](docs/INSTALL-AND-MANUAL-TEST.md).
