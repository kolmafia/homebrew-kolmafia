cask "kolmafia" do
  version "29570"
  sha256 "cca03a4084016a1850ea939f4f31a0f7be5509fa50ebe90cc310d3da292decd3"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29570/KoLmafia-26.12.29570.dmg",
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
