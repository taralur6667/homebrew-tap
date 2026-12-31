cask "notchdock" do
  version "1.0.0"
  sha256 "1a7c8d29969b96c4e160d0f085fe94add90cb20176fc37b016ba08c9e6404e9"

  url "https://fletchlab.pages.dev/downloads/NotchDock-#{version}.dmg"
  name "NotchDock"
  desc "Native Dynamic Notch hub for Apple Silicon Macs with drop shelf, live telemetry & focus timer"
  homepage "https://fletchlab.pages.dev/notchdock"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "NotchDock.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/NotchDock.app"]
  end
end
