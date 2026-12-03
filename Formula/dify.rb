# typed: strict
# frozen_string_literal: true

# Dify
class Dify < Formula
  desc "CLI tool for Dify plugin development"
  homepage "https://github.com/langgenius/dify-plugin-daemon"

  os_name=if OS.mac?
    "darwin"
  elsif OS.linux?
    "linux"
  else
    "unknown"
  end

  arch_name=if Hardware::CPU.arm?
    "arm64"
  elsif Hardware::CPU.intel?
    "amd64"
  else
    "unknown"
  end

  CLI_BIN_NAME = "dify-plugin-#{os_name}-#{arch_name}".freeze

  def self.get_sha256(cli_name)
    CHECKSUM_MAP.fetch(cli_name) do |key|
      raise "Failed to find SHA256 checksum for the file `#{key}`"
    end
  end

  CHECKSUM_MAP = {
    "dify-plugin-darwin-amd64" => "b253e666600d21043fa6270999798157f038555dbe14187a821b03fa72227a22",
    "dify-plugin-darwin-arm64" => "44b59f3f6813e7207d8b2efd98e8672dbcd3d4f507d23a007b03a7ba01a30ee5",
    "dify-plugin-linux-amd64"  => "f7778a1a9b3631e8716cd6d9071368d61bbece4bb2b2103bb1d9705ff1723a39",
    "dify-plugin-linux-arm64"  => "c796640eece0e7a970259905c609d8708109d75226a784215396ad1dd1b7fccd",
  }.freeze

  url "#{homepage}/releases/download/0.6.16/#{CLI_BIN_NAME}"
  version "0.6.16"
  sha256 get_sha256(CLI_BIN_NAME)

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Define the URL and the SHA256 checksum for binary file

  def install
    # move the binary file to bin directory
    bin.install CLI_BIN_NAME.to_s => "dify"
    chmod("+x", "#{bin}/dify")
    system "#{bin}/dify", "version"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/dify version").strip
  end
end
