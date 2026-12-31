cask "cachecut" do
  version "1.0.0"
  sha256 "d0134e721a896fe66d8767c6b7771d9af5d553295232ac707e55629123b9820f"

  url "https://fletchlab.pages.dev/downloads/CacheCut-#{version}.dmg"
  name "CacheCut"
  desc "Native macOS developer disk cleaner for Xcode, npm, Rust, Docker & AI caches"
  homepage "https://fletchlab.pages.dev/cachecut"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "CacheCut.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/CacheCut.app"]
  end
end
