cask "vaultlock" do
  version "1.0.0"
  sha256 "c5925639c05a6711c45ae6f7b95a91818f736d13310f2f41a2f8807fa76a97cd"

  url "https://fletchlab.pages.dev/downloads/VaultLock-#{version}.dmg"
  name "VaultLock"
  desc "Lock Mac apps across all monitors with Touch ID and encrypt files with AES-256-GCM"
  homepage "https://fletchlab.pages.dev/vaultlock"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "VaultLock.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/VaultLock.app"]
  end
end
