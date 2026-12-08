cask "kolmafia" do
  version "29512"
  sha256 "fa502fb505e304492ab298751fceedd62540a78a395b103a7930e5c7839607bc"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29512/KoLmafia-26.12.29512.dmg",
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
