class DesignKit < Formula
  desc "Taste for coding agents: the /design skill and the maccontrol MCP server"
  homepage "https://owencope.is-a.dev/proto/"
  url "https://github.com/OwenCope/homebrew-tap/releases/download/design-kit-0.1.0/design-kit-0.1.0.tar.gz"
  version "0.1.0"
  sha256 "74aea3c4942bd37a3d3f6b7c222c99e223f51b77ae6afae0105ad3215391c093"

  depends_on :macos

  def install
    bin.install "bin/design-mcp", "bin/maccontrol", "bin/design-kit-setup"
    libexec.install Dir["libexec/*"]
  end

  def caveats
    <<~EOS
      Finish with one command, which adds /design and maccontrol to Claude Code, Codex and Cursor:
        design-kit-setup

      Then allow maccontrol in System Settings > Privacy & Security, under Accessibility
      and Screen Recording, and restart your agent.
    EOS
  end

  test do
    out = pipe_output("#{bin}/design-mcp", %Q({"jsonrpc":"2.0","id":1,"method":"tools/list"}\n))
    assert_match "design_route", out
    assert_path_exists libexec/"design-kit.guides"
    assert_path_exists libexec/"THIRD-PARTY-NOTICES.md"
  end
end
