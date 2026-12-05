cask "kolmafia" do
  version "29510"
  sha256 "bce02da4e6d599883d00d989a9fa8454c5fc2d0a6ce08ce3595bd60e07386f05"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29510/KoLmafia-26.12.29510.dmg",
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
