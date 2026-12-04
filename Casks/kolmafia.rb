cask "kolmafia" do
  version "29505"
  sha256 "97679986c60fa28a71abe900147da3181626e6817d15290765a86a1e0da8ed46"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29505/KoLmafia-26.12.29505.dmg",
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
