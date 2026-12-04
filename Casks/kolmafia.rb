cask "kolmafia" do
  version "29503"
  sha256 "0e971ec447154b573115f793cbc91867d9d9dab90cc528bd7cd26d6c65203fcd"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29503/KoLmafia-26.12.29503.dmg",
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
