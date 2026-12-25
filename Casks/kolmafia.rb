cask "kolmafia" do
  version "29562"
  sha256 "18fee95777acce1f6b04620dd72866aea22f547676933b213fb1f6249d07d417"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29562/KoLmafia-26.12.29562.dmg",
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
