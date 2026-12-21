cask "freeside" do
  version "0.1.0"
  sha256 "f64bc1732b9b75392f6eb7b400ff961ab68c70cd3bdcfdeae8090f2ce5f3e708"

  url "https://gitlab.com/wrewtopia-labs-group/freeside-releases/-/releases/v#{version}/downloads/freeside-macos-arm64.dmg"
  name "Freeside"
  desc "Desktop Mastodon client"
  homepage "https://labs.wrewtopia.com/software/freeside/"

  livecheck do
    url "https://gitlab.com/wrewtopia-labs-group/freeside-releases/-/releases"
    regex(%r{/releases/v?(\d+(?:\.\d+)+)/downloads/freeside-macos-arm64\.dmg}i)
    strategy :page_match
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Freeside.app"

  # TODO: zaps
end
