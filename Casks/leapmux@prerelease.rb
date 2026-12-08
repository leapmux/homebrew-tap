# The release workflow of leapmux/leapmux generates this file with
# scripts/homebrew-tap.mjs. Do not edit it: the next release overwrites it.
cask "leapmux@prerelease" do
  version "0.0.1-dev,20261208-112154"

  on_macos do
    sha256 "ac615ba66b1854b7b3c3074afac34b67412312d413004938f73dff6ecae0a448"

    url "https://github.com/leapmux/leapmux/releases/download/prerelease-#{version.csv.second}/leapmux_#{version.csv.first}_darwin_arm64.tar.gz"

    depends_on arch: :arm64

    binary "leapmux_#{version.csv.first}_darwin_arm64/leapmux"
    binary "leapmux_#{version.csv.first}_darwin_arm64/leapmux", target: "lmx"
  end
  on_linux do
    on_arm do
      sha256 "19b909eabc14ced5c35e9745ce8e472c4ee526bcd199335ef2c2d420a2a6fc52"

      url "https://github.com/leapmux/leapmux/releases/download/prerelease-#{version.csv.second}/leapmux_#{version.csv.first}_linux_arm64.tar.gz"

      binary "leapmux_#{version.csv.first}_linux_arm64/leapmux"
      binary "leapmux_#{version.csv.first}_linux_arm64/leapmux", target: "lmx"
    end
    on_intel do
      sha256 "0adc7282901114e400c2c4cfce9551c2b87970e685fb87923cc3e3dc47c40cbe"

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
