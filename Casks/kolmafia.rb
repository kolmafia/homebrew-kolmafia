cask "kolmafia" do
  version "29543"
  sha256 "6f3b77d4a3a940e16fef061cfeac4c95f0c3f99e275456e8fd724ae52c459568"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29543/KoLmafia-26.12.29543.dmg",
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
