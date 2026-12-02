# The release workflow of leapmux/leapmux generates this file with
# scripts/homebrew-tap.mjs. Do not edit it: the next release overwrites it.
cask "leapmux-desktop@prerelease" do
  version "0.0.1-dev,20261202-075432"
  sha256 "c560f49d2aea24a491d72e3f5e1d790aa0064383c46358aa1fcf4ccf74f9c624"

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
