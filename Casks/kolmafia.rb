cask "kolmafia" do
  version "29489"
  sha256 "e6994a46613b8fa309bc0919ddf5a20653551638acc9ab2d9e707572cf776d30"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29489/KoLmafia-26.11.29489.dmg",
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
