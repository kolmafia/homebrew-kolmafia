cask "kolmafia" do
  version "29560"
  sha256 "018fcd7c08c0fbe4ba1c14c9969d201485053477e264a6f1475508a409f863d5"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29560/KoLmafia-26.12.29560.dmg",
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
