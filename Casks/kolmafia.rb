cask "kolmafia" do
  version "29518"
  sha256 "95e8ac50c1e7999866b4b79131850ab4ea45f29873f1b04710f5a4a7f3a60fca"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29518/KoLmafia-26.12.29518.dmg",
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
