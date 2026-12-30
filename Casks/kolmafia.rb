cask "kolmafia" do
  version "29571"
  sha256 "c3d67ca3a246e4f24b51f2b0f03ce028cab43ac7bad487457603d4d088eb0d29"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29571/KoLmafia-26.12.29571.dmg",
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
