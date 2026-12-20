cask "mousecape" do
  version "1813"
  sha256 "969ec7146af527e8900945950e9945f2b15c4eb19ff835f86da6332ec522ffd2"

  url "https://github.com/alexzielenski/Mousecape/releases/download/#{version}/Mousecape_#{version}.zip"
  name "Mousecape"
  desc "Cursor theme editor and manager"
  homepage "https://github.com/alexzielenski/Mousecape"

  livecheck do
    url :url
    regex(/\A(\d+)\z/)
    strategy :github_latest
  end

  depends_on :macos

  app "Mousecape.app"

  zap trash: [
    "~/Library/Caches/com.alexzielenski.Mousecape",
    "~/Library/Preferences/com.alexzielenski.Mousecape.plist",
    "~/Library/Saved Application State/com.alexzielenski.Mousecape.savedState",
  ]

  caveats "To apply cursor themes automatically at login, choose Mousecape → Install Helper Tool in the app."
end
