cask "kolmafia" do
  version "29566"
  sha256 "74700aff5edefcd1b59ed387a59bf8ec6b11f62b94193cbac79720bc792cecd7"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29566/KoLmafia-26.12.29566.dmg",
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
