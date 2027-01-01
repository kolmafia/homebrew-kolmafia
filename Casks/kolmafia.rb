cask "kolmafia" do
  version "29583"
  sha256 "b8cce494b0c790f54a75e5e9698ffcb206def72e13da0ae74f462520929f1a95"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29583/KoLmafia-27.01.29583.dmg",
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
