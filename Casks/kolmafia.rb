cask "kolmafia" do
  version "29495"
  sha256 "cbaa955fe533b22c06b834a442a734bea03a9f1ea286719fd8af94378a1ad889"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29495/KoLmafia-26.12.29495.dmg",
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
