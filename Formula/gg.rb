# typed: false
# frozen_string_literal: true

class Gg < Formula
  desc "A Rust CLI utility for quick git operations"
  homepage "https://github.com/frankwiles/gg"
  version "0.4.2"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.intel?
    url "https://github.com/frankwiles/gg/releases/download/v0.4.2/gg-macos-x86_64"
    sha256 "56ecd55bc80c237376caa2dc70bb3b8b09e1f2b01eb0db7f7ccbb3001e82a63a"

    def install
      bin.install "gg-macos-x86_64" => "gg"
    end
  end

  if Hardware::CPU.arm?
    url "https://github.com/frankwiles/gg/releases/download/v0.4.2/gg-macos-aarch64"
    sha256 "81fe42a29ae8f7227041058739b71977de6832366f32ea27f80632064dcccc9d"

    def install
      bin.install "gg-macos-aarch64" => "gg"
    end
  end

  test do
    system "#{bin}/gg", "--version"
  end
end
