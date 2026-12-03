cask "kolmafia" do
  version "29500"
  sha256 "cb87cdacd91fa20ccc357b710c35920f077af7c412bb14fed29212b48d862fb8"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29500/KoLmafia-26.12.29500.dmg",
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
