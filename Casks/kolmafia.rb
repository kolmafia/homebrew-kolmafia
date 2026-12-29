cask "kolmafia" do
  version "29569"
  sha256 "cd3c391a408172e00854cea6fedbcd18b9ef9560cb672f84b4b553bc94122ebb"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29569/KoLmafia-26.12.29569.dmg",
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
