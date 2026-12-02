class Gravity < Formula
  desc "LLM inference server with hash-pinned LoRA adapters and an eval mode"
  homepage "https://github.com/astro-weights/gravity"
  url "https://github.com/astro-weights/gravity/releases/download/gravity-v0.1.5/gravity-0.1.5-macos-arm64.tar.gz"
  version "0.1.5"
  sha256 "b38ff0a954c93b80f726ee7f3490eb65afe1465a1967cb6002fe077dec05eca5"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    # Only `gravity` goes on PATH; real binaries stay in libexec, so no clash with Homebrew llama.cpp.
    bin.install "bin/gravity"
    (libexec/"gravity").install Dir["libexec/gravity/*"]
    prefix.install "licenses"
  end

  test do
    assert_match "gravity #{version}", shell_output("#{bin}/gravity --version 2>&1")
    # catalog.tsv must reach libexec/gravity for `gravity run`
    assert_match "qwen3.5-9b-terse", shell_output("#{bin}/gravity run --list")
  end
end
