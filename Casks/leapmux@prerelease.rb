# The release workflow of leapmux/leapmux generates this file with
# scripts/homebrew-tap.mjs. Do not edit it: the next release overwrites it.
cask "leapmux@prerelease" do
  version "0.0.1-dev,20261203-215443"

  on_macos do
    sha256 "74b1770d913d9e1aa86dca48c90a07d7c329eb0437acc3f3d02bf8bf24540382"

    url "https://github.com/leapmux/leapmux/releases/download/prerelease-#{version.csv.second}/leapmux_#{version.csv.first}_darwin_arm64.tar.gz"

    depends_on arch: :arm64

    binary "leapmux_#{version.csv.first}_darwin_arm64/leapmux"
    binary "leapmux_#{version.csv.first}_darwin_arm64/leapmux", target: "lmx"
  end
  on_linux do
    on_arm do
      sha256 "33cddd3dcc6ef8a5cd58f264556083fb8f3d39514851ebf71e65015e3077a816"

      url "https://github.com/leapmux/leapmux/releases/download/prerelease-#{version.csv.second}/leapmux_#{version.csv.first}_linux_arm64.tar.gz"

      binary "leapmux_#{version.csv.first}_linux_arm64/leapmux"
      binary "leapmux_#{version.csv.first}_linux_arm64/leapmux", target: "lmx"
    end
    on_intel do
      sha256 "52552c1303de6d98c587498dda31579f1799ce5b6c6b3996fa7b1a269bbb9ba6"

      url "https://github.com/leapmux/leapmux/releases/download/prerelease-#{version.csv.second}/leapmux_#{version.csv.first}_linux_amd64.tar.gz"

      binary "leapmux_#{version.csv.first}_linux_amd64/leapmux"
      binary "leapmux_#{version.csv.first}_linux_amd64/leapmux", target: "lmx"
    end
  end

  name "LeapMux"
  desc "Run a fleet of coding agents on machines you own"
  homepage "https://leapmux.dev/"

  livecheck do
    skip "The release workflow of leapmux/leapmux updates this cask."
  end

  conflicts_with cask: "leapmux"

  caveats <<~EOS
    A LeapMux service that already runs keeps the version that started it.
    After an upgrade, restart it:
      leapmux down
      leapmux up
  EOS
end
