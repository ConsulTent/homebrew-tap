class Mcpcli < Formula
  desc "MCP (Model Context Protocol) client and inspector CLI"
  homepage "https://github.com/ConsulTent/mcpcli"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/ConsulTent/mcpcli/releases/download/v1.6.2/mcp-darwin-arm64"
      sha256 "d07b7030147a58fd28d05039aac9a9ebad143a436b1562726f2894e6726adef0"
    end
    on_intel do
      url "https://github.com/ConsulTent/mcpcli/releases/download/v1.6.2/mcp-darwin-amd64"
      sha256 "086e4ea824bcc96f157afcaaeb8af2027368b8310ea9ae32f9834bc5edf6b41f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ConsulTent/mcpcli/releases/download/v1.6.2/mcp-linux-arm64"
      sha256 "4725125e955cbfbcd8ae8a4e6f12fe8064f259eac10b29fbc44c53dd192214d9"
    end
    on_intel do
      url "https://github.com/ConsulTent/mcpcli/releases/download/v1.6.2/mcp-linux-amd64"
      sha256 "72f759746d0588c2dd8a98de437460077061300c13c87b2a791c5c79f0cafe09"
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
