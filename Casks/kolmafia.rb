cask "kolmafia" do
  version "29516"
  sha256 "b985c1fb1888c6f60504747de94e8d43406970ce6caa8a772359468be3a184c1"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29516/KoLmafia-26.12.29516.dmg",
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
