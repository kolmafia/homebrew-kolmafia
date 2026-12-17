cask "kolmafia" do
  version "29531"
  sha256 "3d7da566ae69e47a874d9697fdfa77bef54585d848bfe53ed00abc9d78853e15"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29531/KoLmafia-26.12.29531.dmg",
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
