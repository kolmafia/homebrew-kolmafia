cask "kolmafia" do
  version "29559"
  sha256 "d9f2446d319264a0c89c0be2b5e01dd57d8a17d7c2e29e4deca3de68436066b3"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29559/KoLmafia-26.12.29559.dmg",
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
