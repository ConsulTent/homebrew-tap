class Mcpcli < Formula
  desc "MCP (Model Context Protocol) client and inspector CLI"
  homepage "https://github.com/ConsulTent/mcpcli"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/ConsulTent/mcpcli/releases/download/v1.7.0/mcp-darwin-arm64"
      sha256 "4d2ac97bb394c080d207545286987221aaa3411546c01b524a624d8814858076"
    end
    on_intel do
      url "https://github.com/ConsulTent/mcpcli/releases/download/v1.7.0/mcp-darwin-amd64"
      sha256 "23b05f2b44cc1e14813c944114a13680de33a9877afb3964a4025498de4a69bc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ConsulTent/mcpcli/releases/download/v1.7.0/mcp-linux-arm64"
      sha256 "f83c28142c5ef9703e254624d4482eabe56388b043fc60ad0f2eaedb9fe77f0f"
    end
    on_intel do
      url "https://github.com/ConsulTent/mcpcli/releases/download/v1.7.0/mcp-linux-amd64"
      sha256 "584dff7aed44807288e0925cba73aec853a02775c654f733ba0accbad51b8f02"
    end
  end

  def install
    binary = Dir.children(".").grep(/\Amcp-/).first
    bin.install binary => "mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcp --version")
  end
end
