class DesignKit < Formula
  desc "Taste for coding agents: the /design skill and the maccontrol MCP server"
  homepage "https://owencope.is-a.dev/proto/"
  url "https://github.com/OwenCope/homebrew-tap/releases/download/design-kit-0.2.0/design-kit-0.2.0.tar.gz"
  version "0.2.0"
  sha256 "262001f3a13b94cc1ab28f738b8321039f47c2c8884423a3b852e56e7752d4b7"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "bin/design-mcp", "bin/maccontrol", "bin/design-kit-setup", "bin/design-kit-frame"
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
