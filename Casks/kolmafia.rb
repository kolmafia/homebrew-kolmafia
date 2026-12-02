cask "kolmafia" do
  version "29498"
  sha256 "ebaea5cdc1b988cf936d414163df044baf318c01a40e0b5785747aa8d6b879fa"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29498/KoLmafia-26.12.29498.dmg",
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
