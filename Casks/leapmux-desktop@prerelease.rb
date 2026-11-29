# The release workflow of leapmux/leapmux generates this file with
# scripts/homebrew-tap.mjs. Do not edit it: the next release overwrites it.
cask "leapmux-desktop@prerelease" do
  version "0.0.1-dev,20261129-005600"
  sha256 "6fdccff411c1e556f9534f79b80bcf5fe12296acb3fa696aa54b0b41e77d2ccc"

  url "https://github.com/leapmux/leapmux/releases/download/prerelease-20261129-005600/LeapMuxDesktop_0.0.1-dev_arm64.dmg",
      verified: "github.com/leapmux/leapmux/"
  name "LeapMux Desktop"
  desc "Run a fleet of coding agents on machines you own"
  homepage "https://leapmux.dev/"

  livecheck do
    skip "The release workflow of leapmux/leapmux updates this cask."
  end

  conflicts_with cask: "leapmux-desktop"
  depends_on arch: :arm64

  app "LeapMux Desktop.app"
end
