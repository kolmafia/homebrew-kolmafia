cask "kolmafia" do
  version "29534"
  sha256 "40c2f8c23f795b2a1a280b8e1c70dabde2f3e3b292741e813af821c387459170"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29534/KoLmafia-26.12.29534.dmg",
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
