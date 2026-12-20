# The release workflow of leapmux/leapmux generates this file with
# scripts/homebrew-tap.mjs. Do not edit it: the next release overwrites it.
cask "leapmux@prerelease" do
  version "0.0.1-dev,20261220-190310"

  on_macos do
    sha256 "1cc031fafaa443aa8fee843da2f9c46eadff21631aa7979cb07bd75ca7abdf00"

    url "https://github.com/leapmux/leapmux/releases/download/prerelease-#{version.csv.second}/leapmux_#{version.csv.first}_darwin_arm64.tar.gz"

    depends_on arch: :arm64

    binary "leapmux_#{version.csv.first}_darwin_arm64/leapmux"
    binary "leapmux_#{version.csv.first}_darwin_arm64/leapmux", target: "lmx"
  end
  on_linux do
    on_arm do
      sha256 "9df9369cd786c5bb7f47f916ccdf0cca46e35ef00269640b89a8504a170f722f"

      url "https://github.com/leapmux/leapmux/releases/download/prerelease-#{version.csv.second}/leapmux_#{version.csv.first}_linux_arm64.tar.gz"

      binary "leapmux_#{version.csv.first}_linux_arm64/leapmux"
      binary "leapmux_#{version.csv.first}_linux_arm64/leapmux", target: "lmx"
    end
    on_intel do
      sha256 "4099e82e5aa51ffd33dd2f50e53f17aea3a67e8ea6492d14b42298b9e4e3f602"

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
