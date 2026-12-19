cask "veilamp-linux" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.1"
  sha256 arm64_linux:  "54f5f436f1e78d13d0125b107ff83a79bc2220a6649471c4aa3dcc2bfad1370c",
         x86_64_linux: "123a67519d04f55a629ad43fc452f30e532616d1c4d7a45199fd2de24b8e784f"

  url "https://gitlab.com/wrewtopia-labs-group/Veilamp/-/releases/v#{version}/downloads/veilamp-linux-#{arch}.AppImage",
      verified: "gitlab.com/wrewtopia-labs-group/Veilamp/"
  name "Veilamp"
  desc "Winamp-inspired music player with peer-to-peer streaming"
  homepage "https://veilamp.com/"

  livecheck do
    url "https://gitlab.com/wrewtopia-labs-group/Veilamp/-/releases/permalink/latest"
    regex(%r{/releases/v?(\d+(?:\.\d+)+)/downloads/veilamp-linux-#{arch}\.AppImage}i)
    strategy :page_match
  end

  depends_on :linux

  app_image "veilamp-linux-#{arch}.AppImage", target: "Veilamp.AppImage"
end
