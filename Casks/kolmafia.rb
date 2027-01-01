cask "kolmafia" do
  version "29584"
  sha256 "818a76d264fdfc3cbaa35c1ad9e76ccfd4448896278145f6810ae9d9e7c89aa9"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29584/KoLmafia-27.01.29584.dmg",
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
