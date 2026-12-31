cask "ldm" do
  version "1.0.0"
  sha256 "f97323bc30aa7ad2b850e1ef13d1a44f85fb9d4d8761396b5b9deed44a4432d9"

  url "https://github.com/taralur6667/ldm-releases/releases/download/v#{version}/LabDownloadManager-#{version}-arm64.dmg"
  name "Lab Download Manager"
  desc "16x multi-part media, HLS/DASH, direct file & BitTorrent download manager"
  homepage "https://fletchlab.pages.dev/ldm"

  depends_on arch: :arm64

  app "Lab Download Manager.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Lab Download Manager.app"]
  end
end
