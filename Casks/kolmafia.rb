cask "kolmafia" do
  version "29508"
  sha256 "184f9f2dd7f687d0dfe2cc982d0715d97cb62bd801f12959a3a1c10ba4a4c3d5"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29508/KoLmafia-26.12.29508.dmg",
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
