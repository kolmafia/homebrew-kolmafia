cask "kolmafia" do
  version "29558"
  sha256 "dafc8a25d8e5a818cae775b667e0a4714f5d59e195cb2d4fec5c4b523c597a96"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29558/KoLmafia-26.12.29558.dmg",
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
