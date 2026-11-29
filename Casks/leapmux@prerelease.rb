# The release workflow of leapmux/leapmux generates this file with
# scripts/homebrew-tap.mjs. Do not edit it: the next release overwrites it.
cask "leapmux@prerelease" do
  version "0.0.1-dev,20261129-005600"

  on_macos do
    sha256 "8120ca9088f44e70dc507c894f7936e454569893a1aeb102d9d3f782e6587eef"

    url "https://github.com/leapmux/leapmux/releases/download/prerelease-20261129-005600/leapmux_0.0.1-dev_darwin_arm64.tar.gz",
        verified: "github.com/leapmux/leapmux/"

    depends_on arch: :arm64

    binary "leapmux_0.0.1-dev_darwin_arm64/leapmux"
    binary "leapmux_0.0.1-dev_darwin_arm64/leapmux", target: "lmx"
  end
  on_linux do
    on_arm do
      sha256 "d588803cf74ce81d646e8c0c8b040dc04cb878cee2a3683ad1d2faf0cf5893e6"

      url "https://github.com/leapmux/leapmux/releases/download/prerelease-20261129-005600/leapmux_0.0.1-dev_linux_arm64.tar.gz",
          verified: "github.com/leapmux/leapmux/"

      binary "leapmux_0.0.1-dev_linux_arm64/leapmux"
      binary "leapmux_0.0.1-dev_linux_arm64/leapmux", target: "lmx"
    end
    on_intel do
      sha256 "e66e5db932d15fdaadf90ab537dd0539df0687acec78fd277afd1a799c5c8544"

      url "https://github.com/leapmux/leapmux/releases/download/prerelease-20261129-005600/leapmux_0.0.1-dev_linux_amd64.tar.gz",
          verified: "github.com/leapmux/leapmux/"

      binary "leapmux_0.0.1-dev_linux_amd64/leapmux"
      binary "leapmux_0.0.1-dev_linux_amd64/leapmux", target: "lmx"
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
