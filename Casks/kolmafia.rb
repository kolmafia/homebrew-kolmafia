cask "kolmafia" do
  version "29502"
  sha256 "9463257c4d4214418086e0f85803f7f52adf1dab3959ff9bc7c0688af4c09128"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29502/KoLmafia-26.12.29502.dmg",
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
