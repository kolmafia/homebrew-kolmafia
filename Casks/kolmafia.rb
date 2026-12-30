cask "kolmafia" do
  version "29572"
  sha256 "b450fc74f638a786a3badc82fe8465cbd3f66345c0df193e6d74fff96cef920c"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29572/KoLmafia-26.12.29572.dmg",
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
