# astro-weights Homebrew tap

Homebrew formulae for [astro-weights](https://github.com/astro-weights) projects.

## gravity

[gravity](https://github.com/astro-weights/gravity) is a fork of llama.cpp: an inference server with hash-pinned LoRA adapters and an eval mode. The formula installs the prebuilt macOS binary from the gravity release (Apple Silicon only).

```bash
brew install astro-weights/tap/gravity
llama-server --version
```

It installs `llama-server`, `llama-cli` and `llama-gravity-repack`. Homebrew's `llama.cpp` installs the first two under the same names, so the two formulae cannot be linked at the same time. Run `brew unlink llama.cpp` first if you have it.

To check the download against the release's build provenance:

```bash
gh attestation verify "$(brew --cache gravity)" -R astro-weights/gravity
```

## License

The formulae in this repository are MIT licensed (see `LICENSE`). Each installed project carries its own license.
