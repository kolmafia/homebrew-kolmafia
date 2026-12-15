cask "kolmafia" do
  version "29524"
  sha256 "610e6b570fa4e750febc69720087780bffc47ef88c773e8792611fa1e85cc7ca"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29524/KoLmafia-26.12.29524.dmg",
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
