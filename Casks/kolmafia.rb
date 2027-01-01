cask "kolmafia" do
  version "29585"
  sha256 "26dcb10801d12ab47b41502ceac23ffef9d667ca4d49462a57d4105257662795"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29585/KoLmafia-27.01.29585.dmg",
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
