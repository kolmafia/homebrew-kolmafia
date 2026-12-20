cask "kolmafia" do
  version "29539"
  sha256 "341c86be235e5d7ca08d8aa2b7915c82b9e18d9e71e277db5f4fa1ff16857e17"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29539/KoLmafia-26.12.29539.dmg",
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
