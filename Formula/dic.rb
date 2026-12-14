# typed: false
# frozen_string_literal: true

class Dic < Formula
  desc "Remove local Docker images using simple text matching"
  homepage "https://github.com/frankwiles/dic"
  license "BSD-3-Clause"
  depends_on :macos

  if Hardware::CPU.intel?
    url "https://github.com/frankwiles/dic/releases/download/v0.5.4/dic-macos-x86_64"
    sha256 "c34a131d968d2bdd9a2e5b365805b8b02765e0e5d49434abbe52bccd3a799359"

    def install
      bin.install "dic-macos-x86_64" => "dic"
    end
  end

  if Hardware::CPU.arm?
    url "https://github.com/frankwiles/dic/releases/download/v0.5.4/dic-macos-aarch64"
    sha256 "309504d3991c6809b1cad2269494d7feb2d09f8d4649557b0a7104596cb8e803"

    def install
      bin.install "dic-macos-aarch64" => "dic"
    end
  end

  test do
    system bin/"dic", "--version"
  end
end
