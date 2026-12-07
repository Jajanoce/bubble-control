# Manifest fixtures

These four JSON files are copies of the manifests used to exercise the Bubble
Control example package against the Utsuwa Mod Host. They are inputs, not packages
to install: none of them is referenced by `SHA256SUMS`, and none of them is bundled,
validated or tested by `tests/package-validate.sh`.

**Their expected outcomes require the Mod Host and have NOT been validated here.**
Nothing in this repository can install, approve, activate, roll back or purge a
package, so the behaviour each fixture provokes is recorded only as "which case it
represents", never as an observed result.

Every file is a byte-for-byte copy from the origin evidence directory
`tasks/bubble-control/odd/tasks/bc6-native-fixtures/` of the `utsuwa-modded` worktree
(`feat/bubble-control`). That directory is internal evidence and is not part of this
repository; the originals stay there. The digests below identify those origin bytes.

## `bubble-incompatible-1.2.0.json`

- Origin path: `tasks/bubble-control/odd/tasks/bc6-native-fixtures/bubble-incompatible-1.2.0.json`
- Size: 468 bytes
- SHA-256: `61523d36e8bc72846b83e3938f54a19bea2999e252734239a29e6bb236048222`
- Case it represents: a later `local.bubble-control` version (`1.2.0`) whose settings
  schema declares `level` in addition to `mode`. Importing it and then invoking
  rollback represents the "current schema has a setting the previous version does not
  have" case, which the Mod Host is expected to refuse as rollback-unavailable rather
  than silently dropping data.

## `digest-probe.json`

- Origin path: `tasks/bubble-control/odd/tasks/bc6-native-fixtures/digest-probe.json`
- Size: 223 bytes
- SHA-256: `46572d9297daa6b1a932ceb4890b33763acf8d780c525b8c387d491109bcd98b`
- Case it represents: a minimal, valid, unrelated package (`local.digest-probe`) used
  for the byte-integrity case. Because one ASCII space after the JSON object changes
  the digest without changing the parsed document, it is the fixture for "the package
  bytes changed between inspection and approval". It also shows that a digest
  identifies bytes, not an author or a package name — the same point `README.md`
  makes for this repository.

## `invalid.json`

- Origin path: `tasks/bubble-control/odd/tasks/bc6-native-fixtures/invalid.json`
- Size: 182 bytes
- SHA-256: `436db6f4640d3c1a3b0213e79108076f873276b6f0ce8b2c32c62793a2cc8e16`
- Case it represents: an invalid document — the object repeats the `id` key
  (`local.dup` and then `local.dup2`). It represents the "the package or settings are
  invalid" refusal, and specifically the duplicate-key case a permissive JSON parser
  would silently accept. `tests/package-validate.sh` rejects duplicate keys for that
  reason even though it never reads this fixture.

## `other-1.1.0.json`

- Origin path: `tasks/bubble-control/odd/tasks/bc6-native-fixtures/other-1.1.0.json`
- Size: 234 bytes
- SHA-256: `fd7356235fa9a956846777fca6d672ef101afc4d33cd8b136c75949bd27e07d5`
- Case it represents: a separate, non-conflicting package (`local.other`) that claims
  the shared `bubble.visibility` capability but not the exclusive
  `ui.bubble.visibility` claim. It represents "another package stays active alongside
  Bubble Control".

## Not copied

The diagnostic patch, the launch script and the review notes from the same evidence
directory are process artifacts for a local diagnostic build. They are not fixtures,
they are not part of any package, and they stay in the origin evidence directory.
