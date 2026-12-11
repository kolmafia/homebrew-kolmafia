cask "kolmafia" do
  version "29514"
  sha256 "51197a1ebadc05dbac16286f05eae3db24142a182c24d64cb80c0cb6550eb0b5"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29514/KoLmafia-26.12.29514.dmg",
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
