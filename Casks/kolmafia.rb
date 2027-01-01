cask "kolmafia" do
  version "29582"
  sha256 "a3d80cda026f30ed4b44d1053ebbbf97a4509c924b2c680d8f7389fe430c9b8c"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29582/KoLmafia-27.01.29582.dmg",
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
