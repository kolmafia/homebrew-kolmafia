cask "kolmafia" do
  version "29542"
  sha256 "587ddb268c554218d6e72ad32d509fb1528b7f7f46693a8ef788239bf7aef5ab"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29542/KoLmafia-26.12.29542.dmg",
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
