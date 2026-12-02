class Gravity < Formula
  desc "LLM inference server with hash-pinned LoRA adapters and an eval mode"
  homepage "https://github.com/astro-weights/gravity"
  url "https://github.com/astro-weights/gravity/releases/download/gravity-v0.1.4/gravity-0.1.4-macos-arm64.tar.gz"
  version "0.1.4"
  sha256 "402056f6934c5aa987aa5cf1b36890069a6b1ea82072af654f6946eacb1c174e"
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
  end
end
