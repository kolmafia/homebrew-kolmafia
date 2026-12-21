cask "kolmafia" do
  version "29548"
  sha256 "efd57df2924f02ede762ac28f84d658d37cd8759468fd50732a1a2ff8b5a6608"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29548/KoLmafia-26.12.29548.dmg",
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
