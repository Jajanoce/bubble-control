# Bubble Control

Bubble Control is a small declarative mod for **Modora** on Linux. It controls
whether Modora shows the speech bubble with the companion's reply next to her 3D
model, in the main window and in the overlay window. The package is only a JSON
manifest (`mod.json`): it contains no code, and Modora's Mod Host provides the
behaviour through the `bubble.visibility` capability that the manifest claims.

The mod has one setting, `mode`:

| `mode` | Effect |
| --- | --- |
| `observe` (default) | The mod only observes. The speech bubble behaves as usual. |
| `show-normal` | The speech bubble is left alone; nothing is hidden. |
| `hide-when-present` | Hides the speech bubble when it would show a reply. The reply stays available in the chat. The mod generates no content and changes no display or provider setting. |

The mod only ever hides a bubble that Modora would display; it never creates
one. If the mod is inactive or the projection cannot be read, the bubble behaves
as usual.

This repository holds two versions of the package, `1.0.0/mod.json` and
`1.1.0/mod.json`. They declare the same capability and the same settings, so
`1.1.0` can be used to update `1.0.0` and to try **Rollback**.

## Install and use

1. In Modora, open **Settings → Developer** and enable **Enable Mods
   administration**. **Mods** then appears in the settings navigation. Mods are
   managed only from the main window.
2. Open **Settings → Mods**, click **Import package**, and enter the full local
   path of `1.0.0/mod.json` (the file, not its folder).
3. Click **Inspect package**: the preview shows the id `local.bubble-control`,
   the version and the capability `bubble.visibility`. Then click **Approve and
   install**.
4. Click **Activate**.
5. In the mod's **Settings**, choose a `mode` and click **Save settings**. With
   `hide-when-present`, the reply no longer appears in the speech bubble.

To update, import `1.1.0/mod.json` and choose **Approve and update**; your
`mode` is kept. **Rollback** returns to the previous version when its settings
are compatible. **Uninstall** removes the package but keeps its local settings;
deleting that data is a separate purge action.

The detailed walkthrough, including update, rollback, uninstall and error
messages, is in [docs/INSTALL-AND-MANUAL-TEST.md](docs/INSTALL-AND-MANUAL-TEST.md).

## Package integrity

Both manifests are kept byte for byte. Do not reformat them: even a whitespace
change changes their identity. To check the files, run
`sha256sum --check SHA256SUMS` from this directory. A matching digest identifies
the exact bytes, not the package's author. Modora does not read `SHA256SUMS`;
it binds your approval to the SHA-256 digest of the bytes you inspected.

### Validating the packages

`sh tests/package-validate.sh` checks the two manifests structurally. It needs
`sh`, `sha256sum` (coreutils) and `python3` on `PATH`, and it can be run from
any working directory because it moves to the repository root itself. It
compares the manifest bytes with `SHA256SUMS` and checks each manifest's shape,
stopping at the first failure with a non-zero exit status. It is not a
functional test: it never installs, approves, activates, hides a bubble or rolls
back anything.

## Contributing & Feedback

Contributions, bug reports, and ideas are welcome!

- Read the [Contributing Guide](CONTRIBUTING.md) to learn how to report problems,
  suggest improvements, and open a pull request.
- Found a bug or have a suggestion? Open an
  [issue](https://github.com/Jajanoce/bubble-control/issues).
- Want to ask a question or discuss an idea? Start a thread in
  [Discussions](https://github.com/Jajanoce/bubble-control/discussions).
- Problems with the Modora desktop app itself belong in
  [Modora](https://github.com/Jajanoce/modora).

Please follow the [Code of Conduct](CODE_OF_CONDUCT.md). For security issues, see
[SECURITY.md](SECURITY.md).

## Licence

AGPL-3.0-or-later. See [LICENSE](LICENSE) and [ATTRIBUTION.md](ATTRIBUTION.md).
