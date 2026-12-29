cask "kolmafia" do
  version "29568"
  sha256 "618a412174a1ab65c24da42728ad30408128f090e1bc61ddad1f5670082fba25"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29568/KoLmafia-26.12.29568.dmg",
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
