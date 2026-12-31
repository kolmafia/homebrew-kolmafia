cask "kolmafia" do
  version "29578"
  sha256 "64558cbddae2cfd0dfa62b8a99201070b8931eff6a54702386170de89ceca2cf"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29578/KoLmafia-26.12.29578.dmg",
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
