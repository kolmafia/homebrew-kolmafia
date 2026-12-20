cask "kolmafia" do
  version "29544"
  sha256 "4f531f131d645749a5576f3878dedc9948f38be0785c92eefb58a1ea084337b9"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29544/KoLmafia-26.12.29544.dmg",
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
