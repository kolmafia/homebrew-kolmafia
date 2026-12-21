cask "kolmafia" do
  version "29550"
  sha256 "c50d1c5ba02138d36d5510722f722891783a868c7c0e3ad46f19f97ea28ed38a"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29550/KoLmafia-26.12.29550.dmg",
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
