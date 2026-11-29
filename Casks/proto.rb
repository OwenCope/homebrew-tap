cask "proto" do
  version "0.1"
  sha256 "a7fc41b9fd05540e2afd131a0191df120ea4559749b14892a7d184a3baf8eacd"

  url "https://github.com/OwenCope/homebrew-tap/releases/download/proto-#{version}/Proto-#{version}.dmg"
  name "Proto"
  desc "Canvas for designing with AI agents"
  homepage "https://owencope.is-a.dev/proto/"

  depends_on macos: :tahoe

  app "Proto.app"

  caveats <<~EOS
    Proto isn't notarized by Apple yet. The first time you open it, macOS says it can't
    check it: open System Settings > Privacy & Security and click Open Anyway, once.
  EOS
end
