cask "kolmafia" do
  version "29493"
  sha256 "bf1a20bf1dd83c695920acd2e95a05e6b0787476e90f7a347eb5849eef6fc750"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29493/KoLmafia-26.11.29493.dmg",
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
