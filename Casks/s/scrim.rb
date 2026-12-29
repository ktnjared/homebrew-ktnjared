cask "scrim" do
  version "0.1.18"
  sha256 "d74054da3d8ac23fc8fb49768b611a3bde168e0da19bc52d746d8ac3c92d4275"

  url "https://gitlab.com/wrewtopia-labs-group/scrim/-/releases/v#{version}/downloads/scrim-macos-arm64.dmg"
  name "Scrim"
  desc "Desktop browser for the web and Veilid"
  homepage "https://scrimbrowser.com/"

  livecheck do
    url "https://gitlab.com/wrewtopia-labs-group/scrim/-/releases/permalink/latest/downloads/release.json"
    regex(/^(\d+(?:\.\d+)+)$/)
    strategy :json do |json, regex|
      next unless json["product"] == "scrim"

      files = json["files"] || []
      next unless files.any? { |file| file["platform"] == "macos-arm64" && file["name"] == "scrim-macos-arm64.dmg" }

      json["version"].to_s[regex, 1]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Scrim.app"

    # TODO: zaps
end
