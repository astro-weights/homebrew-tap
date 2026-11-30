class Gravity < Formula
  desc "LLM inference server with hash-pinned LoRA adapters and an eval mode"
  homepage "https://github.com/astro-weights/gravity"
  url "https://github.com/astro-weights/gravity/releases/download/gravity-v0.1.1/gravity-0.1.1-macos-arm64.tar.gz"
  version "0.1.1"
  sha256 "58169c7f2be74c386f09a8623e3e72dad6d37e231d43249122f1be4fb6e3f4f9"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  conflicts_with "llama.cpp", because: "both install `llama-server` and `llama-cli`"

  def install
    bin.install "bin/llama-server", "bin/llama-cli", "bin/llama-gravity-repack"
    prefix.install "licenses"
  end

  test do
    assert_match "gravity #{version}", shell_output("#{bin}/llama-server --version 2>&1")
  end
end
