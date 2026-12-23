cask "kolmafia" do
  version "29556"
  sha256 "ef8fac26713a7c3e9e35c1e10b0b78df3b016388ebc8b77ace9c7a8f0b7dac34"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29556/KoLmafia-26.12.29556.dmg",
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
