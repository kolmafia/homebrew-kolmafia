cask "kolmafia" do
  version "29519"
  sha256 "d17788eb3332b4f909d3f5f3641866828820759967d532a345f404f090ac231e"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29519/KoLmafia-26.12.29519.dmg",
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
