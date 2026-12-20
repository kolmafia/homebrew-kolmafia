cask "kolmafia" do
  version "29545"
  sha256 "87722506710c5b47192a59cf54e45de3ad29c9f632f727f55b6fee0a909fed4d"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29545/KoLmafia-26.12.29545.dmg",
      verified: "github.com/kolmafia/kolmafia"
  name "KoLmafia"
  desc "Cross-platform application to interface with online RPG Kingdom of Loathing 🍸"
  homepage "https://kolmafia.us/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "KoLmafia.app"

  zap trash: "~/Library/Application Support/KoLmafia"

  caveats do
    depends_on_java "17+"
  end
end
