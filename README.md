# Bubble Control example packages

These two declarative JSON packages are repository examples and test fixtures. They are not bundled, preinstalled, or distributed with Utsuwa.

| File | Validation fixture | Purpose |
| --- | --- | --- |
| `1.0.0/mod.json` | F1 | Install and activate |
| `1.1.0/mod.json` | F2 | Update and roll back with the same settings schema |

Both files preserve the bytes defined by the Mod Host functional validation fixtures. Do not reformat them: even a whitespace change changes their identity. To check the fixture bytes from this directory, run `sha256sum --check SHA256SUMS`. A matching digest identifies the exact bytes, not the package's author.

In an isolated Utsuwa desktop profile, opt in to Mods administration under **Settings → Developer**, then open **Settings → Mods**. Import `1.0.0/mod.json` using its full local path. Inspect and explicitly approve the package, then activate it separately. Use `1.1.0/mod.json` to test an update and the installed mod's **Rollback** action to return to `1.0.0`. Rollback does not necessarily leave the restored package active; check its displayed state. Uninstall preserves local settings; purge is a separate action.

The `mode` setting starts at `observe`. `observe` and `show-normal` leave the native bubble alone. `hide-when-present` suppresses a bubble the native UI would otherwise display; the mod does not generate content or change the app's display or provider settings.
