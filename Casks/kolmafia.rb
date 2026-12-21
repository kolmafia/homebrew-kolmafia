cask "kolmafia" do
  version "29547"
  sha256 "4e4b03f8d88ff330f7bcfa88a408150abf1daa1dde91f7b61afcef795cd3cf53"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29547/KoLmafia-26.12.29547.dmg",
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
