cask "kolmafia" do
  version "29533"
  sha256 "2ddcc9500d985e87b4a2b508fd88e261c5abc5b4b2e8493b0baed95304b1571b"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29533/KoLmafia-26.12.29533.dmg",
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
