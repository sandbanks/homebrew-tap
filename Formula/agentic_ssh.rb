class AgenticSsh < Formula
  desc "MCP server for detached background operations and secure SSH execution"
  homepage "https://github.com/sandbanks/agentic_ssh"
  url "https://github.com/sandbanks/agentic_ssh/archive/refs/tags/v0.6.2.tar.gz"
  sha256 "673a27c6cda8f88828ae8ceab061c2e273338edba9c09485217f8873f28a3407"
  license "MIT"

  bottle do
    root_url "https://github.com/sandbanks/agentic_ssh/releases/download/v0.6.2"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "1fd19cc4042c5e49ec9e196ba78fb6158d55fd0ce7ac5b41114702c0cd917e3a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "518e9b08584d9eb2f796196aae5d4bbe593a68de23d40e3f9fffaf6bb9bd1ee2"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system bin/"agentic_ssh", "--help"
  end
end
