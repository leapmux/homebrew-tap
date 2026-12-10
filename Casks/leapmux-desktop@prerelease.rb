# The release workflow of leapmux/leapmux generates this file with
# scripts/homebrew-tap.mjs. Do not edit it: the next release overwrites it.
cask "leapmux-desktop@prerelease" do
  version "0.0.1-dev,20261210-010326"
  sha256 "31dad4c7b49ed205891e530207653faff975ea1ab49ac214471b921f5641a546"

  url "https://github.com/leapmux/leapmux/releases/download/prerelease-#{version.csv.second}/LeapMuxDesktop_#{version.csv.first}_arm64.dmg"
  name "LeapMux Desktop"
  desc "Run a fleet of coding agents on machines you own"
  homepage "https://leapmux.dev/"

  livecheck do
    skip "The release workflow of leapmux/leapmux updates this cask."
  end

  conflicts_with cask: "leapmux-desktop"
  depends_on arch: :arm64
  depends_on :macos

  app "LeapMux Desktop.app"
end
