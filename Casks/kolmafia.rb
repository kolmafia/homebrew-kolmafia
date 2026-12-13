cask "kolmafia" do
  version "29520"
  sha256 "014049763f986b62f867af433099d13d3e72e260f3c06236b77ed40b14ac02a7"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29520/KoLmafia-26.12.29520.dmg",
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
