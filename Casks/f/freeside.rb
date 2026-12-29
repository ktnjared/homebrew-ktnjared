cask "freeside" do
  version "0.3.1"
  sha256 "a9c2755ec1904d09379a15f34c6ad36aa019fc30061e2cf4fcd73c59461d036f"

  url "https://gitlab.com/wrewtopia-labs-group/freeside-releases/-/releases/v#{version}/downloads/freeside-macos-arm64.dmg"
  name "Freeside"
  desc "Desktop Mastodon client"
  homepage "https://labs.wrewtopia.com/software/freeside/"

  livecheck do
    url "https://gitlab.com/api/v4/projects/wrewtopia-labs-group%2Ffreeside-releases/releases/permalink/latest"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :json do |release, regex|
      links = release.dig("assets", "links") || []
      next unless links.any? { |link| link["direct_asset_url"].to_s.end_with?("/freeside-macos-arm64.dmg") }

      release["tag_name"].to_s[regex, 1]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Freeside.app"

  # TODO: zaps
end
