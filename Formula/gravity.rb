class Gravity < Formula
  desc "LLM inference server with hash-pinned LoRA adapters and an eval mode"
  homepage "https://github.com/astro-weights/gravity"
  url "https://github.com/astro-weights/gravity/releases/download/gravity-v0.1.0/gravity-0.1.0-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "24d22ad81e161612631c05725c1a6e288010bbefbe5a09e8560376c75f635a76"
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
