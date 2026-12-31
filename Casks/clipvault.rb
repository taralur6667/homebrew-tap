cask "clipvault" do
  version "1.0.0"
  sha256 "c276e67861f458ef5b10c3d3b135fad64b6f0b5adeb45897fb9cd1c53ae9f9e2"

  url "https://fletchlab.pages.dev/downloads/ClipVault-#{version}.dmg"
  name "ClipVault"
  desc "Secret-safe macOS clipboard manager with Touch ID masking & AES-256-GCM encryption"
  homepage "https://fletchlab.pages.dev/clipvault"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "ClipVault.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/ClipVault.app"]
  end
end
