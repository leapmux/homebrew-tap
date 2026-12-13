# The release workflow of leapmux/leapmux generates this file with
# scripts/homebrew-tap.mjs. Do not edit it: the next release overwrites it.
cask "leapmux@prerelease" do
  version "0.0.1-dev,20261213-122032"

  on_macos do
    sha256 "75cfa261711968cd26f727cffa5a407fde8f2406881fdf7f3bc76e06915f9f2a"

    url "https://github.com/leapmux/leapmux/releases/download/prerelease-#{version.csv.second}/leapmux_#{version.csv.first}_darwin_arm64.tar.gz"

    depends_on arch: :arm64

    binary "leapmux_#{version.csv.first}_darwin_arm64/leapmux"
    binary "leapmux_#{version.csv.first}_darwin_arm64/leapmux", target: "lmx"
  end
  on_linux do
    on_arm do
      sha256 "4365cd566e69f44995d995198d58b474410682469296198f7eabff7b4aed8656"

      url "https://github.com/leapmux/leapmux/releases/download/prerelease-#{version.csv.second}/leapmux_#{version.csv.first}_linux_arm64.tar.gz"

      binary "leapmux_#{version.csv.first}_linux_arm64/leapmux"
      binary "leapmux_#{version.csv.first}_linux_arm64/leapmux", target: "lmx"
    end
    on_intel do
      sha256 "86dbcb6589c798f98eb244b1a9d4fa29cfb42e161250418d6d48077c10fc0de6"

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
