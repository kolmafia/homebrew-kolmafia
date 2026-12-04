cask "kolmafia" do
  version "29507"
  sha256 "9c43e1687aeefb089dcab3b101d3632f7f274602fd18fc106bdc4105a7b04b33"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29507/KoLmafia-26.12.29507.dmg",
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
