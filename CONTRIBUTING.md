# Contributing to Bubble Control

Thank you for your interest in Bubble Control, a small declarative mod for [Modora](https://github.com/Jajanoce/modora)! Contributions of every kind are welcome, and you don't need to write code to help.

By participating, you agree to follow our [Code of Conduct](CODE_OF_CONDUCT.md).

## Ways to contribute

### Report a bug

If something doesn't work, please [open a bug report](https://github.com/Jajanoce/bubble-control/issues/new?template=bug_report.md). Include the steps to reproduce it, what you expected, what happened, and your environment (Linux distribution, Modora version, and the package version you installed).

### Suggest a feature or share an idea

Feature requests, improvements, and general recommendations are welcome. [Open a feature request or suggestion](https://github.com/Jajanoce/bubble-control/issues/new?template=feature_request.md), or start a thread in [Discussions](https://github.com/Jajanoce/bubble-control/discussions) to talk it through.

### Improve documentation

Clearer instructions, fixes for typos, and examples are valuable contributions and a good place to start.

### Security issues

Please report security problems privately, as described in [SECURITY.md](SECURITY.md). Do not open a public issue for them.

## Pull requests

1. **Fork** this repository on GitHub and clone your fork:
   ```sh
   git clone https://github.com/<your-username>/bubble-control.git
   cd bubble-control
   ```
2. **Create a branch from `main`**:
   ```sh
   git switch -c docs/short-description
   ```
3. Make your changes, keeping them focused on one thing.
4. Validate the packages (see below).
5. Commit with a clear message, push to your fork, and **open a Pull Request against `main`**. Describe what changed and how you checked it.

## Validating the packages

The packages are checked with a small structural validator. It needs `sh`, `sha256sum` (coreutils), and `python3`:

```sh
sh tests/package-validate.sh
```

It compares the manifest bytes with `SHA256SUMS` and checks the shape of each manifest. CI runs the same command on every pull request.

> [!WARNING]
> **Do not reformat the manifest JSON files** (`1.0.0/mod.json` and `1.1.0/mod.json`), including whitespace, indentation, or key order. The manifests are kept byte for byte, and even a whitespace change alters their SHA-256 identity. If you change a manifest on purpose, update `SHA256SUMS` in the same pull request and explain why.

## Pull request checklist

- [ ] `sh tests/package-validate.sh` passes
- [ ] I did not reformat the manifest JSON whitespace unless the change is intentional
- [ ] Documentation is updated if the change affects users

## License

By contributing, you agree that your contributions are licensed under AGPL-3.0-or-later, the license of this repository.
