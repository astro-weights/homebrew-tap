class Gravity < Formula
  desc "LLM inference server with hash-pinned LoRA adapters and an eval mode"
  homepage "https://github.com/astro-weights/gravity"
  url "https://github.com/astro-weights/gravity/releases/download/gravity-v0.1.3/gravity-0.1.3-macos-arm64.tar.gz"
  version "0.1.3"
  sha256 "f539aae9f9b25ea307c17357bf0c42cc632e29e0ee3fa61305240f65070a6eaa"
  license "MIT"
  revision 1

  depends_on arch: :arm64
  depends_on :macos

  def install
    # Renamed so gravity installs beside Homebrew llama.cpp, which owns llama-server and llama-cli.
    bin.install "bin/llama-server" => "gravity-server"
    bin.install "bin/llama-cli" => "gravity-cli"
    bin.install "bin/llama-gravity-repack"
    prefix.install "licenses"
  end

  def caveats
    "Commands: gravity-server, gravity-cli, llama-gravity-repack (llama-server and llama-cli are llama.cpp's)."
  end

  test do
    assert_match "gravity #{version}", shell_output("#{bin}/gravity-server --version 2>&1")
  end
end
