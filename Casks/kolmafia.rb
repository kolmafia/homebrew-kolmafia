cask "kolmafia" do
  version "29564"
  sha256 "96d463c5d18b18e052eb59e3609fed6a423aaa25ebd5e014d1bf3c15e74d2289"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29564/KoLmafia-26.12.29564.dmg",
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
