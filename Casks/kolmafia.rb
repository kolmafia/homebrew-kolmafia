cask "kolmafia" do
  version "29494"
  sha256 "703b961e617f65740902263afb324a40bfc9e25c9f86d18751a3969a04105916"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29494/KoLmafia-26.12.29494.dmg",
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
