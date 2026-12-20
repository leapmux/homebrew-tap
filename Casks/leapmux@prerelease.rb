# The release workflow of leapmux/leapmux generates this file with
# scripts/homebrew-tap.mjs. Do not edit it: the next release overwrites it.
cask "leapmux@prerelease" do
  version "0.0.1-dev,20261220-022319"

  on_macos do
    sha256 "393a48b2675f1f5122330d14fd6fb4b3f1e1f9b5a6896f2eb6cd14a4d0b173db"

    url "https://github.com/leapmux/leapmux/releases/download/prerelease-#{version.csv.second}/leapmux_#{version.csv.first}_darwin_arm64.tar.gz"

    depends_on arch: :arm64

    binary "leapmux_#{version.csv.first}_darwin_arm64/leapmux"
    binary "leapmux_#{version.csv.first}_darwin_arm64/leapmux", target: "lmx"
  end
  on_linux do
    on_arm do
      sha256 "fd36d61b96ceb79c3ef8e21ad3919d3e6e29b754bd5739f18e042921956d723b"

      url "https://github.com/leapmux/leapmux/releases/download/prerelease-#{version.csv.second}/leapmux_#{version.csv.first}_linux_arm64.tar.gz"

      binary "leapmux_#{version.csv.first}_linux_arm64/leapmux"
      binary "leapmux_#{version.csv.first}_linux_arm64/leapmux", target: "lmx"
    end
    on_intel do
      sha256 "9fa6eb39834453cb7a20e2ea1d9e54aeb217186bb55d6590af273bf73b10334d"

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
