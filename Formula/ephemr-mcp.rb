class EphemrMcp < Formula
  desc "Ephemr MCP server for Claude Desktop, Cursor, Codex, and similar"
  homepage "https://ephemr.io/mcp"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/veturu/homebrew-ephemr/releases/download/v0.2.1/ephemr-mcp-darwin-arm64"
      sha256 "679e418a1c5d8e6a468b19d05be85300eea94a52904a26d4d45f672a3a18c379"
    else
      url "https://github.com/veturu/homebrew-ephemr/releases/download/v0.2.1/ephemr-mcp-darwin-amd64"
      sha256 "bf3f9047748d9ef19af8a23b84013fe051cd39c2c899279c1f11b86af485e682"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/veturu/homebrew-ephemr/releases/download/v0.2.1/ephemr-mcp-linux-arm64"
      sha256 "fe8a7989816ed2d04fb349d70355b569976bc0ab356610e349237558e36fdd80"
    else
      url "https://github.com/veturu/homebrew-ephemr/releases/download/v0.2.1/ephemr-mcp-linux-amd64"
      sha256 "241e8516215257af84a1e1fbceecca4dc499286fee37100a5fa76350d711d224"
    end
  end

  def install
    bin.install Dir["ephemr-mcp-*"].first => "ephemr-mcp"
  end

  test do
    system "true"
  end
end
