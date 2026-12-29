cask "veilamp" do
  version "0.5.3"
  sha256 "aaed3823eecefeaba73a3dea6ae84d6f6494059055758bf6401248f75a1f912d"

  url "https://gitlab.com/wrewtopia-labs-group/Veilamp/-/releases/v#{version}/downloads/veilamp-macos-arm64.dmg"
  name "Veilamp"
  desc "Music player with peer-to-peer streaming"
n  homepage "https://veilamp.com/"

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
