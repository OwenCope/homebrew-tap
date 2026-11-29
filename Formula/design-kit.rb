class DesignKit < Formula
  desc "Taste for coding agents: the /design skill and the maccontrol MCP server"
  homepage "https://owencope.is-a.dev/proto/"
  url "https://owencope.is-a.dev/download/design-kit-0.1.0.tar.gz"
  version "0.1.0"
  sha256 "5e1e271d0964b2e1beebf764afa2313e733a2ddbd59009bbb00fdce713633698"

  depends_on :macos

  def install
    bin.install "bin/design-mcp", "bin/maccontrol", "bin/design-kit-setup"
    libexec.install "libexec/design-kit-install.sh"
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
  end
end
