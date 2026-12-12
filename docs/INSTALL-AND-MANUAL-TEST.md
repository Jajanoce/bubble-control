# Install and manual test guide — Utsuwa Mods UI

This guide covers the Bubble Control example packages in this repository against the
Mods administration UI (UI-4) of Utsuwa Modded. It documents `core/develop` at
`441eee8` as read from that commit's source; it is documentation only, and no step in
it has been executed as part of validating this repository.

**Status of the validation.** The manual test is run by the owner, with a local
provider, on 2026-12-16. This repository has no functional tests:
`tests/package-validate.sh` is structural (byte integrity against `SHA256SUMS` plus
manifest shape), so nothing here can install, approve, activate, hide a bubble or roll
back a package. Every expectation below describes what a step is expected to produce,
never a result observed from this repository.

## Important notice: suppression needs a build that includes the projection branch

`hide-when-present` changes what you see only on a core build that contains the branch
`feat/bubble-projection-ui` (work items U1–U4). That branch is **not integrated into
`core/develop`** and is not part of `core/develop` at `441eee8`.

On `core/develop` at `441eee8`, a read-only inspection of the source shows that the Mod
Host validates this manifest, imports, approves, installs, activates and stores the
`mode` setting, and exposes a read-only bubble projection carrying `owner` and `mode`.
No window consumes that projection in that tree: the window-side reader belongs to the
work of the branch above (U1–U4), which is not part of `441eee8`. The package therefore
installs and activates normally, and the native bubble does not change —
`hide-when-present` is inert on that build. This was established by reading the source
at that commit, not by running it.

Everything except the visual effect of the three modes can be exercised on `core/develop`
at `441eee8`. The section "Modes and what to expect" needs a build with
`feat/bubble-projection-ui`.

## 1. Prerequisites

- A desktop build of Utsuwa Modded that contains UI-4 (the Mods administration page).
- An isolated Utsuwa profile, so the test cannot disturb daily-use data.
- The two package files of this repository, unmodified: `1.0.0/mod.json` and
  `1.1.0/mod.json`. Do not reformat them; any byte change alters the digest.
- For the incompatible-rollback case, `tests/fixtures/bubble-incompatible-1.2.0.json`.

### Enable the Mods administration entry

The Mods entry is gated by a developer-mode setting and is not visible by default:

1. Open **Settings → Developer** and find the section titled **Mods**.
2. Enable the checkbox **Enable Mods administration**. Its hint reads *"Shows the
   experimental Mods settings for this profile."*
3. **Mods** now appears in the settings navigation. The setting is stored in the current
   profile's local storage (`utsuwa-mods-developer-mode`), so it is per profile and
   survives a restart of that profile only.
4. Open **Settings → Mods**.

### Administration is main-window only

The Mods page enables administration only in the desktop window labelled `main`. In any
other window it displays *"Mods administration is available only in the main desktop
window."* and no controls. A web build without Tauri exposes no window identity, so the
same notice is what to expect there (source-level; not run).

The overlay never administers mods: every mutating host command requires the main
window and answers `E_UNAUTHORIZED` — *"This window or action is not authorized to
manage mods."* — elsewhere, while the projection read is available to any window.

## 2. Install, approve and activate

1. In **Settings → Mods**, click **Import package**. The panel **Import local package**
   opens with the hint *"Enter the local path to a JSON package."*
2. Enter the **full path of the manifest file**, not its directory:
   `<path-to>/mods/bubble-control/1.0.0/mod.json`.
   Directories are not supported: the host opens the path as a single regular file and
   refuses anything else with `E_SCHEMA` (*"The package or settings are invalid."*).
   Symlinks are refused the same way (source-level; not run).
3. Click **Inspect package**. The preview shows the id `local.bubble-control`, the
   version, `Capabilities: bubble.visibility`, `Exclusive capability: Yes`, and the
   collapsible **Integrity of the exact bytes you approved** with the SHA-256 digest.
   Inspecting changes no state.
4. Click **Approve and install**. Approval and installation are one action for a package
   that is not installed yet; for an already installed id the button reads
   **Approve and update**. There is no reachable path that approves bytes that were never
   inspected.
5. The mod appears in the list with its version and one of the states `Active`,
   `Inactive` or `Disabled`, its provenance (`Source`, `Imported`, `Approval`), and an
   **Activate** / **Deactivate** button. Activate it.

Trust is a **local approval bound to the SHA-256 digest** of the exact imported bytes;
the `Approval` row of an imported package therefore reads `local`. Consequences:

- Changing the bytes after inspection and then approving gives `E_DIGEST`: *"The package
  bytes changed. Inspect the file again before approving it."*
- Installing or updating bytes without a recorded approval gives `E_TRUST`: *"Approve
  this exact package before installing or updating it."*
- The `SHA256SUMS` file in this repository is **not read by the Mod Host**. It exists for
  this repository's own `sha256sum --check` verification only.

### Error messages used in this guide

Displayed text quoted from `messages/en.json` at `441eee8`; the codes are the ones the
host returns and the UI maps to those messages.

| Code | Displayed message |
| --- | --- |
| `E_SCHEMA` | The package or settings are invalid. |
| `E_DIGEST` | The package bytes changed. Inspect the file again before approving it. |
| `E_TRUST` | Approve this exact package before installing or updating it. |
| `E_CONFLICT` | This action conflicts with the current mod state. Refresh the list and check for an active conflicting mod. |
| `E_UNAUTHORIZED` | This window or action is not authorized to manage mods. |
| `E_ROLLBACK_UNAVAILABLE` | No compatible previous version and settings are available for rollback. |

## 3. Modes and what to expect

The `mode` setting starts at `observe`. Change it in the mod's **Settings** block: a
selector named `mode` with the values `observe`, `hide-when-present` and `show-normal`,
then **Save settings**, which writes only the values that changed.

| Mode | Expected effect |
| --- | --- |
| `observe` | The mod only observes. The native bubble is unaffected. |
| `show-normal` | The native bubble is left alone; nothing is suppressed. |
| `hide-when-present` | Suppresses only a bubble the native UI would display. The mod generates no content and changes no display or provider setting. |

Both `main` and `overlay` are expected to show the same decision for every mode, and a
restart inside the same profile is expected to restore the committed revision and mode.
The visual half of this table is unverified on `core/develop` at `441eee8`; see the
notice above. On a build that includes the work of `feat/bubble-projection-ui`,
`hide-when-present` is expected to be the mode where the reply stays in the chat and no
bubble appears.

The overlay cannot mutate settings: its window is not the main window, so saving from
there is refused with `E_UNAUTHORIZED` and the stored `mode` is unchanged.

## 4. Update, rollback, uninstall

1. Import `1.1.0/mod.json` by its full path, click **Inspect package**, then **Approve
   and update**. Both versions declare the same capability and the same settings schema,
   so no **Consent to changed capabilities** checkbox is expected and the stored `mode`
   value is expected to survive. An update is refused with `E_CONFLICT` if the imported
   version is not newer than the installed one.
2. **Rollback** restores the previous version and its stored settings snapshot when the
   two schemas are compatible. Rollback does not necessarily leave the restored package
   active — check the state shown next to it.
3. **Uninstall** removes the package but preserves local settings and any stored data.
   Deletion is a separate **Purge retained mod data** block: type the uninstalled id,
   click **Review data purge**, then **Permanently purge data**.
4. Incompatible rollback: with 1.0.0 installed, import
   `tests/fixtures/bubble-incompatible-1.2.0.json` and update to it, then click
   **Rollback**. Expect `E_ROLLBACK_UNAVAILABLE` — *"No compatible previous version and
   settings are available for rollback."* — with 1.2.0 still active and its settings
   unchanged. The fixture's settings schema declares `level` in addition to `mode`, which
   1.0.0 does not declare.

## 5. Fixtures

Only what `tests/fixtures/README.md` states. None of these files is referenced by
`SHA256SUMS`, and none of their outcomes has been validated in this repository.

| Fixture | Case it represents |
| --- | --- |
| `digest-probe.json` | A valid, unrelated package whose bytes change between inspection and approval — the byte-integrity case, expected to answer `E_DIGEST`. |
| `invalid.json` | An invalid document that repeats the `id` key — the "package or settings are invalid" refusal (`E_SCHEMA`). |
| `other-1.1.0.json` | A separate, non-conflicting package claiming the shared `bubble.visibility` capability but not the exclusive claim — it stays active alongside Bubble Control. |
| `bubble-incompatible-1.2.0.json` | A later version with a settings schema that has a setting the previous version lacks — the rollback-unavailable case. |

## 6. Acceptance checklist A1–A12

Source: the preserved BC-6 evidence of this package's history. A1 and A2 have no text in
that plan (they are named only as "A1/A2 through the UI" and defined outside it), and A5,
A6, A9 and A11 are not specified for Bubble Control; those six are listed as text-less
placeholders and must not be scored.

- [ ] **A1** — not specified — do not score
- [ ] **A2** — not specified — do not score
- [ ] **A3** — main and overlay show the same decision for every mode; after a restart in the same profile, the committed revision and mode are restored
- [ ] **A4** — a non-conflicting package (`other-1.1.0.json`, id `local.other`) stays active alongside Bubble Control and the UI shows both as Active
- [ ] **A5** — not specified — do not score
- [ ] **A6** — not specified — do not score
- [ ] **A7** — the overlay never calls mutations (**previously code review and a browser test only — needs native evidence here**); widened capabilities ask for re-consent in the UI before approval or install
- [ ] **A8** — an invalid, wrong-digest or untrusted package gives a clear error and leaves no partial state (snapshot unchanged); the `E_TRUST` case was **previously covered only by a host test and a browser test with an injected error — needs native evidence here**
- [ ] **A9** — not specified — do not score
- [ ] **A10** — Core smoke unchanged (chat without providers: UI/typing; settings; overlay; Linux close; exit 0) and the web build compiles and works without Tauri
- [ ] **A11** — not specified — do not score
- [ ] **A12** — rollback with compatible settings restores them (**previously a host test only — needs native evidence here**); incompatible rollback shows `E_ROLLBACK_UNAVAILABLE`; uninstall preserves data; only a confirmed purge deletes

A3, A4, A10 and the incompatible half of A12 had owner-run native evidence in that
history; A7, A8 and the compatible half of A12 did not, which is what the three marked
items above ask to close.
