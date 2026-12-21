cask "font-maple-mono-ktn" do
  version "1757259363"
  sha256 :no_check

  url "https://github.com/ktnjared/font-maple-mono-ktn/releases/download/v#{version}/KlonMono-NF-CN-ktnjared-v#{version}.zip",
      verified: "github.com/ktnjared/font-maple-mono-nf-cn-ktnjared/"
  name "Maple Mono KTN"
  desc "Opinionated customization of Maple Mono font with Nerd Fonts"
  homepage "https://github.com/ktnjared/font-maple-mono-ktn"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "Maple-Mono-KTN-NF-Bold.ttf"
  font "Maple-Mono-KTN-NF-BoldItalic.ttf"
  font "Maple-Mono-KTN-NF-ExtraBold.ttf"
  font "Maple-Mono-KTN-NF-ExtraBoldItalic.ttf"
  font "Maple-Mono-KTN-NF-ExtraLight.ttf"
  font "Maple-Mono-KTN-NF-ExtraLightItalic.ttf"
  font "Maple-Mono-KTN-NF-Italic.ttf"
  font "Maple-Mono-KTN-NF-Light.ttf"
  font "Maple-Mono-KTN-NF-LightItalic.ttf"
  font "Maple-Mono-KTN-NF-Medium.ttf"
  font "Maple-Mono-KTN-NF-MediumItalic.ttf"
  font "Maple-Mono-KTN-NF-Regular.ttf"
  font "Maple-Mono-KTN-NF-SemiBold.ttf"
  font "Maple-Mono-KTN-NF-SemiBoldItalic.ttf"
  font "Maple-Mono-KTN-NF-Thin.ttf"
  font "Maple-Mono-KTN-NF-ThinItalic.ttf"

  caveats <<~EOS
    This font includes Nerd Font glyphs.
    Installed to ~/Library/Fonts and available system-wide.
  EOS
end
