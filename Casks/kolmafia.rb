cask "kolmafia" do
  version "29506"
  sha256 "c878f2be264a7fb717734634982b587cf8ffddcf3e51690d59a67029800d3a85"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29506/KoLmafia-26.12.29506.dmg",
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
