cask "kolmafia" do
  version "29549"
  sha256 "8d56c1d2684266e6a40f598d9a06968703b8c1edf4e0993cbe93cfc18a168cec"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29549/KoLmafia-26.12.29549.dmg",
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
