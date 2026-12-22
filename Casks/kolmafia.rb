cask "kolmafia" do
  version "29552"
  sha256 "b33978b0bde2a832760da1d811acd8302a8dd030d927e49888c21efdb1253d1f"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29552/KoLmafia-26.12.29552.dmg",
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
