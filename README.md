# astro-weights Homebrew tap

Homebrew formulae for [astro-weights](https://github.com/astro-weights) projects.

## gravity

[gravity](https://github.com/astro-weights/gravity) is a fork of llama.cpp: an inference server with hash-pinned LoRA adapters and an eval mode. The formula installs the prebuilt macOS binary from the gravity release (Apple Silicon only).

```bash
brew install astro-weights/tap/gravity
gravity --version
```

It puts one command on your PATH, `gravity` (`gravity serve`, `gravity cli`, `gravity repack`). The real binaries (`llama-server`, `llama-cli`, `llama-gravity-repack`) sit in the formula's `libexec`, off PATH, so gravity installs beside Homebrew's `llama.cpp`. Up to 0.1.3 the formula put `llama-server` and `llama-cli` on PATH and conflicted with `llama.cpp`.

To check the download against the release's build provenance:

```bash
gh attestation verify "$(brew --cache gravity)" -R astro-weights/gravity
```

## License

The formulae in this repository are MIT licensed (see `LICENSE`). Each installed project carries its own license.
