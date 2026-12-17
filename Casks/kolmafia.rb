cask "kolmafia" do
  version "29529"
  sha256 "4a9261cf9b03584ea7d529409040062f7e21e1f05cb637738f3bf34e2b9d6fb0"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29529/KoLmafia-26.12.29529.dmg",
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
