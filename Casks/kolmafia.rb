cask "kolmafia" do
  version "29546"
  sha256 "50387d33a0a17cf730c51faf7a6a636b8c6534ac0cd350c4c0849a3c10d2bcb8"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29546/KoLmafia-26.12.29546.dmg",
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
