#!/bin/sh
# Structural validation for the Bubble Control example packages.
#
# This is not a functional test and it is not a build. It checks two things only:
#   1. the two manifest files still have the bytes recorded in SHA256SUMS;
#   2. each manifest has the shape this package is supposed to declare.
#
# What it cannot check is anything about behaviour: installing, approving,
# activating, suppressing a bubble or rolling back all require the Modora Mod
# Host, and none of that has been validated from this repository.
#
# Usage: sh tests/package-validate.sh
# Exit status: 0 when every check passes, non-zero on the first failure.

set -eu

cd "$(dirname "$0")/.." || {
    printf 'FAIL: cannot enter the repository root\n' >&2
    exit 1
}

fail() {
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

printf '== byte integrity: SHA256SUMS ==\n'
sha256sum -c SHA256SUMS ||
    fail "the package bytes do not match SHA256SUMS"

for manifest in 1.0.0/mod.json 1.1.0/mod.json; do
    [ -f "$manifest" ] || fail "missing manifest $manifest"
    expected_version=$(dirname "$manifest")
    printf '== manifest shape: %s (declared version must be %s) ==\n' \
        "$manifest" "$expected_version"
    python3 -c '
import json
import sys

path = sys.argv[1]
expected_version = sys.argv[2]


def fail(message):
    sys.stderr.write("FAIL: %s: %s\n" % (path, message))
    sys.exit(1)


def expect(label, actual, expected):
    if actual != expected:
        fail("%s: expected %r, found %r" % (label, expected, actual))
    print("  ok: %s == %r" % (label, actual))


def reject_duplicate_keys(pairs):
    # The Mod Host rejects a manifest with duplicate keys; a package that
    # silently collapses them would not be the package anyone reviewed.
    seen = set()
    for key, _value in pairs:
        if key in seen:
            raise ValueError("duplicate key %r" % (key,))
        seen.add(key)
    return dict(pairs)


with open(path, "rb") as handle:
    raw = handle.read()

try:
    doc = json.loads(raw.decode("utf-8"), object_pairs_hook=reject_duplicate_keys)
except (UnicodeDecodeError, ValueError) as error:
    fail("not a valid JSON document: %s" % (error,))

if not isinstance(doc, dict):
    fail("the document root is not a JSON object")

expect("top-level keys", sorted(doc), sorted([
    "schemaVersion",
    "hostApi",
    "id",
    "version",
    "capabilities",
    "exclusive",
    "settings",
    "contribution",
]))

expect("schemaVersion", doc["schemaVersion"], 1)
expect("id", doc["id"], "local.bubble-control")
expect("version", doc["version"], expected_version)

expect("hostApi", doc["hostApi"], {"min": "1.0.0", "max": "1.0.0"})
expect("capabilities", doc["capabilities"], ["bubble.visibility"])
expect("exclusive", doc["exclusive"], ["ui.bubble.visibility"])

settings = doc["settings"]
expect("settings keys", sorted(settings), ["mode"])
mode = settings["mode"]
expect("settings.mode.type", mode["type"], "enum")
expect("settings.mode.values", mode["values"],
       ["observe", "hide-when-present", "show-normal"])
expect("settings.mode.default", mode["default"], "observe")

expect("contribution", doc["contribution"], {
    "kind": "speech-bubble",
    "windows": ["main", "overlay"],
    "modeSetting": "mode",
})
' "$manifest" "$expected_version" ||
        fail "$manifest does not have the expected shape"
done

printf 'OK: package bytes and manifest shapes are consistent\n'
