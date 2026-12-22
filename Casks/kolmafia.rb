cask "kolmafia" do
  version "29554"
  sha256 "7d773baf2cd29df7095e0050323d20f17d1e1bdec1770793dee65743b11214ec"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29554/KoLmafia-26.12.29554.dmg",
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
