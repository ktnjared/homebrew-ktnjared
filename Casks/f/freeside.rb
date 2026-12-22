cask "freeside" do
  version "0.3.0"
  sha256 "086087b255c0ea89a8e9fc68c70b335457c5482e18933c4b398e7529e8e9f760"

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
