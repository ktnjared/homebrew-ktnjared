cask "veilamp" do
  version "0.5.1"
  sha256 "94a41e53b4cf4fc4f3fede6fd5256861960b21bce1467daebb3d31f85c1d8649"

  url "https://gitlab.com/wrewtopia-labs-group/Veilamp/-/releases/v#{version}/downloads/veilamp-macos-arm64.dmg",
      verified: "gitlab.com/wrewtopia-labs-group/Veilamp/"
  name "Veilamp"
  desc "Music player with peer-to-peer streaming"
  homepage "https://veilamp.com/"

  livecheck do
    url "https://gitlab.com/api/v4/projects/86817098/releases/permalink/latest"
    regex(%r{/releases/v(\d+(?:\.\d+)+)/downloads/veilamp-macos-arm64\.dmg"}i)
    strategy :page_match
  end

  depends_on arch: :arm64
  depends_on :macos

  app "veilamp.app"

  zap trash: [
    "~/Library/Caches/com.veilamp.app",
    "~/Library/HTTPStorages/com.veilamp.app.binarycookies",
    "~/Library/Preferences/com.veilamp.app.plist",
    "~/Library/WebKit/com.veilamp.app",
  ]
end
