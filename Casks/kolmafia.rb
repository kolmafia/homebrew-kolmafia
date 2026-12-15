cask "kolmafia" do
  version "29526"
  sha256 "98a1c01dc8805f3007549bcc871f81153a3bff6333c8d12d022a9fde22d899de"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29526/KoLmafia-26.12.29526.dmg",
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
