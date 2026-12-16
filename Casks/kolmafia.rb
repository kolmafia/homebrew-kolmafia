cask "kolmafia" do
  version "29527"
  sha256 "04c22658d37265606e8cd616b686f79aa7f9f3a7d6d32666620d44fae92ff86d"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29527/KoLmafia-26.12.29527.dmg",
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
