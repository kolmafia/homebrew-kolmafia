cask "kolmafia" do
  version "29515"
  sha256 "cddd112445c250cb35821c2bfa1e89bd32caabc825a1358a47cbdea594092e77"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29515/KoLmafia-26.12.29515.dmg",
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
